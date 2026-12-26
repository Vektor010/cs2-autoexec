<#
.SYNOPSIS
    1-Click Installer for CS2 Competitive Autoexec (EN / RU).
.DESCRIPTION
    Auto-detects Steam and Counter-Strike 2 cfg directory via libraryfolders.vdf,
    creates a timestamped backup of existing cfg files, installs EN or RU config,
    optionally applies a crosshair preset and DPI-matched sensitivity (832 eDPI),
    and checks cs2_video.txt for Exclusive Fullscreen and Reflex Off.
#>
[CmdletBinding()]
param(
    [ValidateSet('EN', 'RU', '')]
    [string]$Lang = '',
    [ValidateSet('1', '2', '3', '')]
    [string]$Crosshair = '',
    [int]$Dpi = 0,
    [switch]$FixVideo,
    [switch]$DryRun,
    [string]$CustomCfgDir = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-SteamInstallPath {
    foreach ($regPath in @('HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam')) {
        if (Test-Path $regPath) {
            $props = Get-ItemProperty $regPath -ErrorAction SilentlyContinue
            if ($props.SteamPath) {
                $p = $props.SteamPath -replace '/', '\'
                if (Test-Path $p) { return $p }
            }
            if ($props.InstallPath) {
                $p = $props.InstallPath -replace '/', '\'
                if (Test-Path $p) { return $p }
            }
        }
    }
    foreach ($fallback in @("${env:ProgramFiles(x86)}\Steam", "$env:ProgramFiles\Steam")) {
        if ($fallback -and (Test-Path $fallback)) { return $fallback }
    }
    return $null
}

function Find-CS2CfgPath {
    param([string]$SteamPath)
    $relCfg = 'steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg'
    $candidates = New-Object System.Collections.Generic.List[string]
    if ($SteamPath) {
        $candidates.Add((Join-Path $SteamPath $relCfg))
        $vdf = Join-Path $SteamPath 'steamapps\libraryfolders.vdf'
        if (Test-Path $vdf) {
            $raw = Get-Content $vdf -Raw -Encoding UTF8
            foreach ($m in [regex]::Matches($raw, '"path"\s+"([^"]+)"')) {
                $libPath = ($m.Groups[1].Value -replace '\\\\', '\') -replace '/', '\'
                $candidates.Add((Join-Path $libPath $relCfg))
            }
        }
    }
    # Fallback: check common library roots on all fixed drives
    foreach ($drv in ([System.IO.DriveInfo]::GetDrives() | Where-Object { $_.DriveType -eq 'Fixed' -and $_.IsReady })) {
        $r = $drv.RootDirectory.FullName
        $candidates.Add((Join-Path $r "SteamLibrary\$relCfg"))
        $candidates.Add((Join-Path $r "Steam\$relCfg"))
        $candidates.Add((Join-Path $r "Games\SteamLibrary\$relCfg"))
    }
    foreach ($c in ($candidates | Select-Object -Unique)) {
        if (Test-Path $c) { return $c }
    }
    return $null
}

function Backup-ExistingConfig {
    param([string]$CfgDir, [bool]$IsDryRun)
    $targets = @('autoexec.cfg', 'knifeMenu.cfg', 'autoexec', 'gamemodes')
    $existing = @($targets | Where-Object { Test-Path (Join-Path $CfgDir $_) })
    if ($existing.Count -eq 0) { return $null }

    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $backupDir = Join-Path $CfgDir "backup_autoexec_$stamp"
    if (-not $IsDryRun) {
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        foreach ($item in $existing) {
            Copy-Item (Join-Path $CfgDir $item) (Join-Path $backupDir $item) -Recurse -Force
        }
    }
    return $backupDir
}

function Update-CrosshairPreset {
    param([string]$CrosshairFile, [string]$Preset, [bool]$IsDryRun)
    if ($Preset -eq '1' -or -not (Test-Path $CrosshairFile)) { return }
    $content = Get-Content $CrosshairFile -Raw -Encoding UTF8

    if ($Preset -eq '2') {
        $map = @{
            'cl_crosshairdot'         = '0'
            'cl_crosshairsize'        = '2'
            'cl_crosshairthickness'   = '1'
            'cl_crosshairgap'         = '-2'
            'cl_crosshaircolor_r'     = '0'
            'cl_crosshaircolor_g'     = '255'
            'cl_crosshaircolor_b'     = '0'
        }
    } elseif ($Preset -eq '3') {
        $map = @{
            'cl_crosshairdot'         = '1'
            'cl_crosshairsize'        = '1.5'
            'cl_crosshairthickness'   = '1'
            'cl_crosshairgap'         = '-1'
            'cl_crosshaircolor_r'     = '0'
            'cl_crosshaircolor_g'     = '255'
            'cl_crosshaircolor_b'     = '255'
        }
    } else { return }

    foreach ($k in $map.Keys) {
        $val = $map[$k]
        $content = [regex]::Replace($content, "(?m)^($k\s+)\S+", "`${1}$val")
    }
    if (-not $IsDryRun) {
        [System.IO.File]::WriteAllText($CrosshairFile, $content, [System.Text.UTF8Encoding]::new($false))
    }
}

function Update-MouseSensitivity {
    param([string]$SensFile, [int]$MouseDpi, [bool]$IsDryRun)
    if ($MouseDpi -le 0 -or -not (Test-Path $SensFile)) { return $null }
    $sens = [Math]::Round((832.0 / $MouseDpi), 2).ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture)
    $content = Get-Content $SensFile -Raw -Encoding UTF8
    $content = [regex]::Replace($content, '(?m)^(sensitivity\s+)"[^"]+"', "`${1}`"$sens`"")
    if (-not $IsDryRun) {
        [System.IO.File]::WriteAllText($SensFile, $content, [System.Text.UTF8Encoding]::new($false))
    }
    return $sens
}

function Inspect-Cs2VideoFiles {
    param([string]$SteamPath, [bool]$ApplyFix, [bool]$IsDryRun)
    if (-not $SteamPath) { return @() }
    $userdata = Join-Path $SteamPath 'userdata'
    if (-not (Test-Path $userdata)) { return @() }
    $results = @()
    $videoFiles = Get-ChildItem $userdata -Recurse -Filter 'cs2_video.txt' -ErrorAction SilentlyContinue
    foreach ($vf in $videoFiles) {
        $raw = Get-Content $vf.FullName -Raw -Encoding UTF8
        $borderless = if ($raw -match '"setting\.nowindowborder"\s+"(\d+)"') { $Matches[1] } else { '?' }
        $reflex = if ($raw -match '"setting\.r_low_latency"\s+"(\d+)"') { $Matches[1] } else { '?' }
        $fixed = $false
        if ($ApplyFix -and ($borderless -ne '0' -or $reflex -ne '0')) {
            if (-not $IsDryRun) {
                Copy-Item $vf.FullName "$($vf.FullName).bak" -Force
                $updated = $raw -replace '("setting\.nowindowborder"\s+")\d+(")', '${1}0$2'
                $updated = $updated -replace '("setting\.r_low_latency"\s+")\d+(")', '${1}0$2'
                [System.IO.File]::WriteAllText($vf.FullName, $updated, [System.Text.UTF8Encoding]::new($false))
            }
            $fixed = $true
        }
        $results += [PSCustomObject]@{
            Path            = $vf.FullName
            NoWindowBorder  = $borderless
            Reflex          = $reflex
            Fixed           = $fixed
        }
    }
    return $results
}

# --- Interactive Prompts when parameters are omitted ---
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not $Lang) {
    Write-Host ""
    Write-Host "  ======================================================" -ForegroundColor Cyan
    Write-Host "    CS2 COMPETITIVE AUTOEXEC · 1-CLICK INSTALLER" -ForegroundColor White
    Write-Host "  ======================================================" -ForegroundColor Cyan
    Write-Host "  [1] English (EN)" -ForegroundColor Green
    Write-Host "  [2] Russian (RU)" -ForegroundColor Yellow
    $choice = Read-Host "  Select language / Выберите язык (1 or 2, default 1)"
    $Lang = if ($choice -eq '2') { 'RU' } else { 'EN' }
}

$isRu = ($Lang -eq 'RU')
$srcRoot = if ($isRu -and (Test-Path (Join-Path $scriptRoot 'ru\autoexec.cfg'))) { Join-Path $scriptRoot 'ru' } else { $scriptRoot }

$steamPath = Get-SteamInstallPath
$cfgDir = if ($CustomCfgDir) { $CustomCfgDir } else { Find-CS2CfgPath -SteamPath $steamPath }

if (-not $cfgDir) {
    $promptMsg = if ($isRu) { "Не удалось найти папку CS2 cfg. Введите полный путь к game\csgo\cfg" } else { "Could not auto-detect CS2 cfg folder. Enter full path to game\csgo\cfg" }
    $cfgDir = Read-Host $promptMsg
}
if (-not (Test-Path $cfgDir)) {
    throw "Target cfg directory not found: $cfgDir"
}

if (-not $Crosshair) {
    Write-Host ""
    if ($isRu) {
        Write-Host "  Выберите прицел:" -ForegroundColor Cyan
        Write-Host "  [1] Красный крест 2/2/0 + точка (по умолчанию)"
        Write-Host "  [2] Зелёный Pro 2/1/-2 (без точки)"
        Write-Host "  [3] Бирюзовый компактный 1.5/1/-1 + точка"
        $Crosshair = Read-Host "  Выбор (1-3, Enter = 1)"
    } else {
        Write-Host "  Select crosshair preset:" -ForegroundColor Cyan
        Write-Host "  [1] Red Static 2/2/0 + Dot (default)"
        Write-Host "  [2] Pro Green 2/1/-2 (no dot)"
        Write-Host "  [3] Cyan Compact 1.5/1/-1 + Dot"
        $Crosshair = Read-Host "  Choice (1-3, Enter = 1)"
    }
    if ($Crosshair -notin @('1', '2', '3')) { $Crosshair = '1' }
}

if ($Dpi -eq 0 -and -not $DryRun) {
    $dpiMsg = if ($isRu) { "  Введите DPI вашей мыши для расчёта 832 eDPI (Enter = оставить 800 DPI / 1.04)" } else { "  Enter your mouse DPI for 832 eDPI (Enter = keep 800 DPI / 1.04)" }
    $dpiIn = Read-Host $dpiMsg
    if ($dpiIn -match '^\d+$') { $Dpi = [int]$dpiIn } else { $Dpi = 800 }
} elseif ($Dpi -eq 0) {
    $Dpi = 800
}

# --- 1. Backup existing config ---
$backup = Backup-ExistingConfig -CfgDir $cfgDir -IsDryRun $DryRun
if ($backup) {
    Write-Host ("  [BACKUP] Saved existing cfg to: $backup") -ForegroundColor DarkGray
}

# --- 2. Copy config files (copy into $cfgDir so existing folders are updated, never nested) ---
if (-not $DryRun) {
    Copy-Item (Join-Path $srcRoot 'autoexec.cfg') (Join-Path $cfgDir 'autoexec.cfg') -Force
    Copy-Item (Join-Path $srcRoot 'knifeMenu.cfg') (Join-Path $cfgDir 'knifeMenu.cfg') -Force
    foreach ($sub in @('autoexec', 'gamemodes')) {
        $dstSub = Join-Path $cfgDir $sub
        New-Item -ItemType Directory -Force -Path $dstSub | Out-Null
        Copy-Item (Join-Path $srcRoot "$sub\*") $dstSub -Recurse -Force
    }
}

# --- 3. Apply crosshair preset & DPI sensitivity ---
$targetCrosshair = Join-Path $cfgDir 'autoexec\crosshair.cfg'
$targetSens = Join-Path $cfgDir 'autoexec\mouse_sensitivity.cfg'
Update-CrosshairPreset -CrosshairFile $targetCrosshair -Preset $Crosshair -IsDryRun $DryRun
$newSens = Update-MouseSensitivity -SensFile $targetSens -MouseDpi $Dpi -IsDryRun $DryRun

# --- 4. Check cs2_video.txt ---
$videoReports = @(Inspect-Cs2VideoFiles -SteamPath $steamPath -ApplyFix $FixVideo -IsDryRun $DryRun)
if ($videoReports.Count -gt 0 -and -not $FixVideo -and -not $DryRun -and -not $CustomCfgDir) {
    $needsFix = @($videoReports | Where-Object { $_.NoWindowBorder -ne '0' -or $_.Reflex -ne '0' })
    if ($needsFix.Count -gt 0) {
        $vMsg = if ($isRu) { "  Обнаружен cs2_video.txt не в Полном экране или с Reflex. Исправить на Fullscreen + Reflex Off? (y/N)" } else { "  Found cs2_video.txt without Exclusive Fullscreen or with Reflex ON. Fix to Fullscreen + Reflex Off? (y/N)" }
        $ans = Read-Host $vMsg
        if ($ans -match '^(y|yes|д|да)$') {
            $videoReports = @(Inspect-Cs2VideoFiles -SteamPath $steamPath -ApplyFix $true -IsDryRun $DryRun)
        }
    }
}

Write-Host ""
if ($isRu) {
    Write-Host "  [OK] Установка завершена ($Lang) -> $cfgDir" -ForegroundColor Green
    if ($newSens) { Write-Host "  [DPI] $Dpi DPI -> sensitivity `"$newSens`" (832 eDPI)" -ForegroundColor Cyan }
    Write-Host "  [STEAM] Добавьте в параметры запуска: +exec autoexec -nojoy -full -forcenovsync -novid -noreflex" -ForegroundColor Yellow
} else {
    Write-Host "  [OK] Installation complete ($Lang) -> $cfgDir" -ForegroundColor Green
    if ($newSens) { Write-Host "  [DPI] $Dpi DPI -> sensitivity `"$newSens`" (832 eDPI)" -ForegroundColor Cyan }
    Write-Host "  [STEAM] Add Launch Options: +exec autoexec -nojoy -full -forcenovsync -novid -noreflex" -ForegroundColor Yellow
}
if ($DryRun) {
    Write-Host "  [DRY-RUN] No files were modified." -ForegroundColor Magenta
}
