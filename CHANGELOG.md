# Changelog

All notable changes to **CS2 Competitive Autoexec 2026** are documented in this file.

## [1.5.2] - 2026-12-26

### Fixed & Improved
- **Installer Reliability & Rollback (`Install-Autoexec.ps1`):**
  - Fixed `Set-StrictMode -Version Latest` property check (`Get-SafeRegProp`) when `HKCU:\Software\Valve\Steam\SteamPath` is absent on fresh systems.
  - Moved backups into a clean unified `cfg\_autoexec_backups\<timestamp>\` directory and added **1-click Restore** (`[R]` in menu / `-Restore` flag).
  - Added auto-detection of the player's current CS2 sensitivity from `cs2_user_convars_0_slot0.vcfg` (`K` / `-KeepCurrentSens`) alongside the DPI → `832 eDPI` calculator.
  - Handled missing `setting.nowindowborder` / `setting.r_low_latency` keys when fixing `cs2_video.txt`.
- **CI (`release.yml`):** Enabled `FORCE_JAVASCRIPT_ACTIONS_TO_NODE24: true` to clear the Node 20 deprecation warning.

## [1.5.1] - 2026-12-26

### Fixed
- **Installer (`Install-Autoexec.ps1`):**
  - Fixed PowerShell 5.1 `Copy-Item` folder-nesting bug when `autoexec\` or `gamemodes\` already exist in `cfg\`.
  - Added fallback drive scanning across all fixed drives (`SteamLibrary\`, `Steam\`, `Games\SteamLibrary\`) and forward-slash normalization for `SteamPath` / `libraryfolders.vdf`.

## [1.5.0] - 2026-12-26

### Added
- **1-Click Installer (`Install-Autoexec.bat` & `Install-Autoexec.ps1`):**
  - Auto-detects Steam and CS2 `cfg\` path via `libraryfolders.vdf`.
  - Creates a timestamped backup (`backup_autoexec_<timestamp>\`) before overwriting any existing config.
  - Interactive **EN / RU** language selection, **3 Crosshair Presets**, **mouse DPI → 832 eDPI** calculator, and optional `cs2_video.txt` check/fix for Exclusive Fullscreen (`nowindowborder "0"`) and Reflex Off (`r_low_latency "0"`).
- **Live Console Crosshair Presets (`autoexec/crosshair.cfg` & `ru/autoexec/crosshair.cfg`):** Added `ch_red`, `ch_green`, and `ch_cyan` aliases for instant switching in CS2 console.
- **GitHub Actions Auto-Release (`.github/workflows/release.yml`):** Automatically validates EN/RU `.cfg` parity (0 Cyrillic in EN), builds `autoexec-en-<tag>.zip` and `autoexec-ru-<tag>.zip`, and publishes the GitHub Release on `v*` tags.
- **Console Output Preview (`assets/cs2_console_preview.svg` & `.ru.svg`):** Added visual preview of the `ae` console cheat sheet in both READMEs.

## [1.4.0] - 2026-12-26

### Added & Redesigned
- **Bilingual EN & RU Config Packs:**
  - Translated all root `.cfg` comments, console output (`audio.cfg`, `hud.cfg`), and the startup keybind cheat sheet (`autoexec/printMsg.cfg`) into **English** for international players.
  - Preserved the complete **Russian-commented** `.cfg` pack and Russian console cheat sheet inside [`ru/`](ru/) with 100% identical binds, aliases, and Source 2 ConVars.
  - Release now ships **2 ready-to-extract archives**: `autoexec-en-v1.4.0.zip` (English) and `autoexec-ru-v1.4.0.zip` (Russian).
- **Unified Vektor010 Fluent Presentation (`README.md` & `README.ru.md`):**
  - Promoted English `README.md` as primary for SEO and moved Russian documentation to `README.ru.md`.
  - Replaced heavy/mixed assets with lightweight Fluent CS2 SVG banners and architecture diagrams (`cs2_hero_banner.svg`, `cs2_architecture.svg`, `cs2_crosshair_hud.svg` + `.ru.svg` variants) and unified `for-the-badge` action/social buttons.
  - Added beginner-friendly explanations, Steam launch options breakdown (`+exec autoexec -nojoy -full -forcenovsync -novid -noreflex`), and [`LICENSE`](LICENSE) (MIT).

## [1.3.1] - 2026-12-20

### Improved & Benchmarked
- **CS2 Benchmark Record (`1920x1440`, RTX 5080 + Ryzen 7 9850X3D):** **`Avg = 1122.2 FPS` / `P1 (1% Low) = 425.0 FPS`** (`FrameTotal Avg = 0.89 ms`, `P99 = 2.35 ms`).
- **Engine & FPS Tuning (`autoexec.cfg`, `autoexec/video.cfg`):**
  - Switched `engine_low_latency_sleep_after_client_tick` from `true` to `false` (CS2 default pacing for higher Avg and cleaner P99).
  - Added engine optimizations in `autoexec.cfg`: `cl_disable_ragdolls 1`, `cl_autohelp 0`, `demo_flush 0`, `r_drawparticles 0`.
  - Synced `autoexec/keybinds.cfg` (unbound arrow keys `scancode79–82` so accidental presses no longer alter crosshair size/gap).
- **Documentation & Evidence:**
  - Added `assets/cs2_vprof_1122fps.png` screenshot of the `1122.2 / 425.0` run.
  - Updated `README.md` and `README_EN.md` with the benchmark comparison table, Steam launch options (`-novid -nojoy -full -forcenovsync +exec autoexec`), and clear guidance on why Reflex (`r_low_latency`), `engine_low_latency_sleep_after_client_tick`, Borderless Windowed, forced `16x AF`, and `VSync / G-SYNC` must stay off.
