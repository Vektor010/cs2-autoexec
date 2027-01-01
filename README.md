<div align="center">

<img src="assets/cs2_hero_banner.svg" width="100%" alt="CS2 Competitive Autoexec — Modular Counter-Strike 2 Configuration Suite"/>

# CS2 Competitive Autoexec

**Modular Tournament-Grade Configuration Suite for Counter-Strike 2 (Source 2 Sub-Tick)**  
*Minimal input buffer, crisp footstep audio (Crisp EQ), static 2/2/0 crosshair, 13 independent modules, and 7 practice modes built for Premier and Faceit.*

<br/>

[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README.md)
[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/cs2-autoexec?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/cs2-autoexec/releases/latest)
[![CS2](https://img.shields.io/badge/CS2-Source_2_Sub--Tick-568CFF?style=for-the-badge&labelColor=080D18)](#quick-installation)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## Contents

1. [Quick Installation](#quick-installation)
2. [Features](#features)
3. [Configuration Architecture](#configuration-architecture)
4. [Crosshair & HUD](#crosshair--hud)
5. [Keybinds](#keybinds)
6. [Audio Settings](#audio-settings)
7. [Training Modes](#training-modes)
8. [Benchmarks](#benchmarks)
9. [FAQ](#faq)
10. [Telegram Community](#search-tags-topics)

---

## Quick Installation

### Option A — 1-Click Installer (Recommended for Beginners)
1. Go to **[Releases (v1.5.2)](https://github.com/Vektor010/cs2-autoexec/releases/latest)** and download your preferred archive:
   - **`autoexec-en-v1.5.2.zip`** — English comments & console cheat sheet
   - **`autoexec-ru-v1.5.2.zip`** — Russian comments & console cheat sheet (`ru/`)
2. Extract anywhere and run **[`Install-Autoexec.bat`](Install-Autoexec.bat)**:
   - Automatically finds your CS2 `cfg\` folder via Steam `libraryfolders.vdf` and fixed-drive scan.
   - Backs up your existing `cfg` files into `_autoexec_backups\<timestamp>\` (supports 1-click **`[R]` Restore**).
   - Lets you choose **EN / RU** and either keep your current CS2 sensitivity (`K`) or auto-calculate `832 eDPI` from your **mouse DPI** (keeps your signature `2/2/0` crosshair intact).
   - Optionally checks `cs2_video.txt` and sets **Exclusive Fullscreen** (`nowindowborder "0"`) + **Reflex Off** (`r_low_latency "0"`).

### Option B — Manual Installation
1. Extract `autoexec.cfg`, `knifeMenu.cfg`, `autoexec/`, and `gamemodes/` directly into your CS2 `cfg` directory:

```text
<SteamLibrary>\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\
```

> [!NOTE]
> Make sure `autoexec.cfg` and the `autoexec\` folder sit directly inside `cfg\` (not `cfg\autoexec\autoexec.cfg`). Main `.cfg` files at the repository root have **English** comments and console output; a full **Russian-commented** copy is available in [`ru/`](ru/) with identical binds and settings.

2. Open **Steam** → **Library** → Right-click **Counter-Strike 2** → **Properties** → **Launch Options** and add:

```text
+exec autoexec -nojoy -full -forcenovsync -novid -noreflex
```

| Launch Option | What It Does & Advantage |
| :--- | :--- |
| **`+exec autoexec`** | **Activates this config automatically** every time CS2 starts (loads `autoexec.cfg` and all 13 modules). |
| **`-nojoy`** | Disables joystick/gamepad polling so the game does not waste background input cycles. |
| **`-full`** | Forces **Exclusive Fullscreen** mode for lower input latency and cleaner frame pacing compared to Borderless Windowed. |
| **`-forcenovsync`** | Prevents VSync from capping FPS or adding frame delay. |
| **`-novid`** | Skips the startup intro video so CS2 launches faster. |
| **`-noreflex`** *(optional)* | Completely disables **NVIDIA Reflex** initialization at the engine level so game updates never re-enable `LowLatencySleep` (remove it if you want to toggle Reflex in the in-game menu). |

> [!TIP]
> After launching CS2, double-check **Settings → Video → Display Mode** and make sure **Fullscreen** is selected (`cs2_video.txt` can occasionally revert to Fullscreen Windowed after updates).

3. Launch CS2, open the console with <kbd>~</kbd>, and type `ae` to display the loaded module and keybind summary:

<div align="center">
  <img src="assets/cs2_console_preview.svg" width="100%" alt="CS2 Console Output Preview for ae command"/>
</div>

---

## Features

**New to CS2 configs?** An `autoexec` is a startup configuration that automatically loads your crosshair, audio, network, video, and keybinds every time CS2 launches — so you never lose settings after patches or dig through console commands.

Unlike random configs pasted together from old CS:GO videos, this pack is built specifically for **CS2 (Source 2)** and organized cleanly:

- **Drop-In & Layout-Independent:** Works out of the box on any keyboard language (`EN` / `RU` / `EU`) via hardware `scancode` mapping — Alt+Tabbing or switching OS language never breaks controls.
- **Zero Input Buffer & Clean FPS:** Disables hidden engine sleep and buffering (`engine_no_focus_sleep 0`, `engine_low_latency_sleep_after_client_tick false`, `cl_net_buffer_ticks 0`, `battery_saver false`, `joystick 0`), sets `rate "1000000"`, and trims unnecessary CPU overhead (`cl_disable_ragdolls 1`, `cl_autohelp 0`, `demo_flush 0`, `r_drawparticles 0`).
- **Clean 2026 Source 2 Syntax:** Zero dead CS:GO leftovers (`cl_usenewbob`, `snd_mixahead`, deprecated crosshair vars, `<unbound>` string binds); startup console clears cleanly via `clear`.
- **Crisp Footstep Audio (`Crisp EQ`):** Uses `snd_headphone_eq 1`, forced stereo (`snd_surround_speakers 0`), disabled perspective correction, muted menu/round music (`0%`), calibrated 10s bomb warning (`12%`), and a 21-step quadratic volume mixer.
- **13 Modular Files + 7 Practice Modes:** Every setting lives in its own commented file (`crosshair.cfg`, `audio.cfg`, `keybinds.cfg`, etc.) plus ready-to-use practice modes (`prac`, `warmup`, `kz`, `lkz`, `bhop`, `vv`, `uidemo`) and `knife` menu (`sv_cheats 1`).

| Comparison | CS2 Competitive Autoexec | Typical Random Configs |
| :--- | :---: | :---: |
| **CS2 Source 2 Syntax** | ✅ 100% valid 2026 commands | ❌ Broken CS:GO leftovers |
| **Keyboard Layout (`RU` / `EN`)** | ✅ Hardware `scancode` (zero breaks) | ❌ Breaks on non-EN layouts |
| **Structure** | ✅ 13 commented modules + 7 modes | ❌ One cluttered unreadable file |
| **Audio & Crosshair** | ✅ `Crisp EQ` + static `2/2/0` + AUG/SG fix | ❌ Default or uncalibrated |

---

## Configuration Architecture

The configuration is split into **13 independent modules** and **7 practice modes** instead of one cluttered monolithic file:

<div align="center">
  <img src="assets/cs2_architecture.svg" width="100%" alt="CS2 Competitive Autoexec Modular Execution Flow"/>
</div>

| File / Folder | Purpose |
| :--- | :--- |
| [`autoexec.cfg`](autoexec.cfg) | Entry point: resets legacy binds (`unbindall`), sets console `log_color` channels, loads all 13 modules, and prints the summary. |
| [`autoexec/aliases.cfg`](autoexec/aliases.cfg) | Console shortcuts (`ae`, `prac`, `bhop`, `kz`, `lkz`, `vv`, `uidemo`, `comp`, `hax`, `rg`, `dc`, `q`) and `+bomb-drop`, `toggleNoclip`, `refundAll`. |
| [`autoexec/audio.cfg`](autoexec/audio.cfg) | `Crisp EQ`, `snd_surround_speakers 0`, music mute, 10s bomb warning (`0.0144`), 21-step mixer (`=/-`), and `End` mute toggle. |
| [`autoexec/buybinds.cfg`](autoexec/buybinds.cfg) | Fast Loadout slot & Numpad buy binds without overlapping combat keys. |
| [`autoexec/crosshair.cfg`](autoexec/crosshair.cfg) | Static red `2/2/0` crosshair with center dot, sharp AWP scope lines, and AUG / SG 553 zoom dot fix. |
| [`autoexec/game.cfg`](autoexec/game.cfg) | `developer 0`, `joystick 0`, disabled auto silencer detach (`cl_silencer_mode 0`), sniper and observer settings. |
| [`autoexec/hud.cfg`](autoexec/hud.cfg) | Uncentered full-map radar (`0.40`), frame-drop telemetry, `[` and `]` network diagnostics. |
| [`autoexec/keybinds.cfg`](autoexec/keybinds.cfg) | Full competitive layout using hardware `scancode` mapping (arrow keys `scancode79–82` unbound to prevent accidental crosshair edits). |
| [`autoexec/mouse_sensitivity.cfg`](autoexec/mouse_sensitivity.cfg) | `sensitivity "1.04"` (`832 eDPI` @ `800 DPI`, `~50.0 cm/360°`), `zoom_sensitivity_ratio "1.00"`, `m_yaw 0.022`. |
| [`autoexec/network.cfg`](autoexec/network.cfg) | `rate "1000000"`, `cl_net_buffer_ticks 0`, `cq_buffer_bloat_msecs_max 64`, disabled client-side hit prediction. |
| [`autoexec/trash_talk.cfg`](autoexec/trash_talk.cfg) | 30 aligned sarcastic coach lines bound to <kbd>F10</kbd>, safe for Trust Factor. |
| [`autoexec/video.cfg`](autoexec/video.cfg) | `fps_max 0`, `fps_max_ui 240`, `r_fullscreen_gamma 2.06`, `engine_no_focus_sleep 0`, `r_player_visibility_mode 1`. |
| [`autoexec/viewmodel.cfg`](autoexec/viewmodel.cfg) | Optimal competitive viewmodel (`fov 68`, `x 2.5`, `y 2.0`, `z -2.0`) for Source 2. |
| [`autoexec/printMsg.cfg`](autoexec/printMsg.cfg) | Clears startup log noise and prints a clean keybind cheat sheet in console. |
| [`gamemodes/`](gamemodes) + [`knifeMenu.cfg`](knifeMenu.cfg) | Local practice configs (`practice`, `competitive`, `kz`, `vanilla_kz`, `bhop`, `1v1`, `demo_viewer`) and knife menu (`knife`). |

---

## Crosshair & HUD

<div align="center">
  <img src="assets/cs2_crosshair_hud.svg" width="100%" alt="Crosshair, HUD and Crisp EQ Audio Overview"/>
</div>

```text
crosshair 1; cl_crosshairstyle 4; cl_crosshairdot 1; cl_crosshairsize 2; cl_crosshairthickness 2; cl_crosshairgap 0; cl_crosshair_drawoutline 0; cl_crosshair_t 0; cl_crosshair_recoil 0; cl_crosshairalpha 255; cl_crosshaircolor_r 255; cl_crosshaircolor_g 0; cl_crosshaircolor_b 0; cl_crosshair_sniper_width 1; cl_sniper_show_inaccuracy 0; cl_ironsight_usecrosshaircolor 1; cl_ironsight_dot_scale 1; cl_crosshair_friendly_warning 0
```

| ConVar | Value | Purpose |
| :--- | :---: | :--- |
| `cl_crosshairstyle` | `4` | Static cross (stays fixed while moving and shooting) |
| `cl_crosshairsize` / `thickness` / `gap` | `2` / `2` / `0` | Compact proportions readable on bright and dark maps |
| `cl_crosshairdot` | `1` | Center dot for precise long-range headshots |
| `cl_crosshair_recoil` | `0` | Keeps crosshair locked at screen center instead of following recoil |
| `cl_sniper_show_inaccuracy` | `0` | Crisp thin AWP / Scout scope lines without blur |
| `cl_ironsight_dot_scale` | `1` | Clean colored sight dot inside AUG / SG 553 scopes |
| `cl_crosshair_friendly_warning` | `0` | Disables distracting friendly-fire warning indicator |
| `ch_red` / `ch_green` / `ch_cyan` | Console alias | Instant console switch between Red `2/2/0`, Pro Green `2/1/-2`, and Cyan `1.5/1/-1` |

---

## Keybinds

### Combat, Utility & Movement

| Key | Command / Alias | Action |
| :--- | :--- | :--- |
| <kbd>Left Shift</kbd> | `+duck` | Crouch (ergonomic inversion reducing pinky strain) |
| <kbd>Left Ctrl</kbd> | `+sprint` | Slow Walk |
| <kbd>Space</kbd> | `+jump` | Jump (`MWHEELUP` / `MWHEELDOWN` switch weapons) |
| <kbd>C</kbd> | `+bomb-drop` | Instant C4 drop without holding the bomb |
| <kbd>X</kbd> | `slot12` | Healthshot |
| <kbd>Space</kbd> + <kbd>K</kbd> | `-attack` | Consistent Jumpthrow (`sh1ro` scheme) |
| <kbd>Z</kbd> / <kbd>V</kbd> / <kbd>6</kbd> / <kbd>7</kbd> | `Smoke` / `HE` / `Molly` / `Decoy` | Direct grenade slots (auto-buy enabled on `6` and `7`) |
| <kbd>H</kbd> | `switchhands` | Toggle left / right weapon hand |
| <kbd>MOUSE4</kbd> / <kbd>MOUSE5</kbd> | `Radar Zoom` / `voiceToggle` | Radar zoom (`0.35 ↔ 0.70`) / toggle team voice |
| <kbd>Left Alt</kbd> | `+voicerecord` | Push-to-Talk voice chat |

### Buy Binds, Audio, Telemetry & Utility

| Key | Command / Alias | Action |
| :--- | :--- | :--- |
| <kbd>J</kbd> / <kbd>U</kbd> | `buyVest` / `buyVestHelm` | Kevlar / Kevlar + Helmet |
| <kbd>;</kbd> <kbd>L</kbd> <kbd>'</kbd> <kbd>I</kbd> <kbd>O</kbd> | `buyRifle0–4` | Quick rifle purchase from Loadout slots |
| <kbd>P</kbd> <kbd>,</kbd> <kbd>/</kbd> <kbd>.</kbd> | `buyPistol` / `buyMidTier` | Pistols, SMGs, and shotguns |
| <kbd>F3</kbd> / <kbd>F4</kbd> / <kbd>Backspace</kbd> | `autobuy` / `rebuy` / `refundAll` | Autobuy / rebuy / refund all round purchases |
| <kbd>=</kbd> / <kbd>-</kbd> (<kbd>Num +/-</kbd>) | `volumeUp` / `volumeDown` | Silent 21-step quadratic volume mixer (`±5%`) |
| <kbd>End</kbd> / <kbd>Home</kbd> | `mute_toggle` / `clear` | Mute with volume restore / clear console |
| <kbd>Delete</kbd> / <kbd>F5</kbd> | `ignorerad` / `clutch_mode_toggle` | Ignore radio / clutch mute until round end |
| <kbd>F8</kbd> / <kbd>F9</kbd> | `cl_drawhud` / `net_connections_stats` | Hide HUD / SDR routing summary |
| <kbd>[</kbd> / <kbd>]</kbd> | `debug-hud` / `debug-console` | FPS & Loss telemetry / console network summary |
| <kbd>F10</kbd> / <kbd>N</kbd> | `tt` / `toggleNoclip` | Coach chat lines / `noclip` flight (`sv_cheats 1`) |

---

## Audio Settings

[`autoexec/audio.cfg`](autoexec/audio.cfg) is tuned for clear footstep and utility positioning without distracting background audio:

- **EQ & Soundstage:** Uses `snd_headphone_eq 1` (**Crisp EQ**), forced stereo (`snd_surround_speakers 0`), and disabled perspective correction (`snd_steamaudio_enable_perspective_correction false`).
- **Instant Mic Sampling:** `voice_always_sample_mic 1` prevents clipping the first syllable on Push-to-Talk.
- **Zero Distracting Music:** All menu, MVP, round-start, and round-end music channels are set to `0.00`, keeping only the 10-second bomb warning (`snd_tensecondwarning_volume 0.0144` — `12%` volume).
- **Quadratic Volume Mixer:** <kbd>=</kbd> / <kbd>-</kbd> (and <kbd>Numpad +</kbd> / <kbd>-</kbd>) adjust volume smoothly in `5%` perceptual steps, while <kbd>End</kbd> mutes and restores your active level.

---

## Training Modes

Open the console (<kbd>~</kbd>) on a local server and enter any shortcut from [`gamemodes/`](gamemodes):

| Command | File | Description |
| :--- | :--- | :--- |
| `prac` | [`gamemodes/practice.cfg`](gamemodes/practice.cfg) | Utility practice server: infinite grenades, trajectories, `sv_cheats 1` |
| `warmup` | [`gamemodes/competitive.cfg`](gamemodes/competitive.cfg) / `fast` | Fast round restart and pre-match warmup |
| `kz` / `lkz` | [`gamemodes/kz.cfg`](gamemodes/kz.cfg) / [`vanilla_kz.cfg`](gamemodes/vanilla_kz.cfg) | Movement and strafing practice (Kreedz / Vanilla KZ) |
| `bhop` | [`gamemodes/bhop.cfg`](gamemodes/bhop.cfg) | Bunnyhop movement practice |
| `vv` | [`gamemodes/1v1.cfg`](gamemodes/1v1.cfg) | 1v1 duel server configuration |
| `uidemo` | [`gamemodes/demo_viewer.cfg`](gamemodes/demo_viewer.cfg) | Clean demo playback and review configuration |
| `knife` | [`knifeMenu.cfg`](knifeMenu.cfg) | Practice knife spawn menu (`sv_cheats 1`) |

---

## Benchmarks

<details>
<summary><b>FPS Benchmark Record (1920×1440: 1104.5 Avg / 442.3 P1 · 1% Low Record), What to Keep Off, and Windows / BIOS Stack</b></summary>

<br/>

<div align="center">
  <img src="assets/cs2_vprof_1104fps_442p1.png" width="90%" alt="CS2 VProf Benchmark: 1104.5 Avg FPS and 442.3 P1"/>
</div>

<br/>

Tested on **Windows 11 Pro 26H2 (Build 26300) · RTX 5080 + Ryzen 7 9850X3D · 64 GB DDR5 6000 MHz** (`fpsheaven` / `BY ANGEL`, 120s, 132,162 frames):

| Stage | Avg FPS | 1% Low (`P1`) | `FrameTotal` (`Avg / P99`) |
| :--- | :---: | :---: | :---: |
| Baseline (Borderless + Reflex Boost) | `1018.3` | `394.2` | `0.98 / 2.54 ms` |
| Exclusive Fullscreen + Reflex Off + Engine Tune | `1096.0` | `389.5` | `0.91 / 2.57 ms` |
| NVIDIA Profile + App-Controlled AF (`FCLK 2000`, `tRP 36`) | `1122.2` | `425.0` | `0.89 / 2.35 ms` |
| **Latest: Retuned RAM (`FCLK 2100`, `tRP 28`, `Nitro 1/2/0`)** | **`1104.5`** | **`442.3`** | **`0.91 / 2.26 ms`** |

### Settings to Keep Disabled at High FPS
1. **NVIDIA Reflex (`r_low_latency 2`):** Inserts `LowLatencySleep` (up to `0.60 ms`/frame) at 1000+ FPS — keep `r_low_latency 0`.
2. **`engine_low_latency_sleep_after_client_tick true`:** Keep `false`.
3. **Borderless Windowed (`nowindowborder 1`):** Use Exclusive Fullscreen (`nowindowborder 0`) for lower input latency and cleaner frame pacing.
4. **Forced `16x AF` / `Quality` in Driver:** Keep `High performance (20)` + `Application-controlled (0)`.
5. **VSync & Global G-SYNC:** Force Off (`fps_max 0`).

### Companion Vektor010 Stack (Windows, GPU & BIOS)
- **[Win11 Gaming & Latency Optimizer](https://github.com/Vektor010/windows-11-gaming-optimizer)** — PCIe/GPU MSI mode, `MMCSS Games`, USB/NVMe anti-sleep, service cleanup, and `NV-Global-Gaming.nip`.
- **BIOS / RAM / CPU:** MSI MPG X870E EDGE TI WIFI (`1.A93`, AGESA `1.3.0.1d`), Ryzen 7 9850X3D, 64 GB (`2×32 GB`) ADATA DDR5 `6000 MT/s` 1:1 (`MCLK=UCLK=3000`, `FCLK=2100–2167`), `CL28-36-28-40-76 1T`, `Nitro 1/2/0`.

<div align="center">
  <img src="assets/bios_ram_pbo_timings.png" width="90%" alt="RAM and PBO Timings (ZenTimings + Ryzen SDT)"/>
</div>

<details>
<summary><b>⚙️ Full BIOS, Voltages, DDR5 Timings & Stability Results (9850X3D · 64 GB DR)</b></summary>

<br/>

| Category | Parameters |
| :--- | :--- |
| **Platform & RAM** | AMD Ryzen 7 9850X3D · MSI MPG X870E EDGE TI WIFI (`1.A93`) · `2×32 GB` Hynix Dual Rank (`6000 MT/s` 1:1, active P12 fan) |
| **Clocks & Switches** | `MCLK=UCLK=3000 MHz` · `FCLK=2100` (`2167` testing) · `GDM=Disabled` · `Power Down=Disabled` · `Nitro=1/2/0` · `BankSwapMode=Swap APU` · `Spread Spectrum=Disabled` · `Curve Optimizer=Disabled` (FCLK stability) |
| **Voltages** | `VSOC 1.185V` · `MEM VDD 1.400V` · `MEM VDDQ 1.300V` · `CPU VDDIO 1.300V` · `CLDO VDDP 0.90–0.95V` · `VDDG=Auto` · `ODT/RTT=Auto` |
| **Main Timings** | `tCL 28` · `tRCDWR 16` · `tRCDRD 36` · `tRP 28` · `tRAS 40` · `tRC 76` · `tWR 48` · `tRFC1 384` · `tREFI 65535` |
| **Sub & Turn Around** | `tRTP 12` · `tRRDL 12` · `tRRDS 8` · `tFAW 32` · `tWTRL 14` · `tWTRS 3` · `tRDRDSCL 5` · `tWRWRSCL 6` · `tRDRDSC/tWRWRSC 1/1` · `tRDRDSD/DD 8/8` · `tWRWRSD/DD 8/8` · `tWRRD 7` · `tRDWR 16` |
| **Verified Stability** | **Linpack Xtreme** (`FCLK 2167`, `Nitro 1/2/0`, no core parking): `636.82 Avg / 638.31 Max GFlops` (`PASSED`) · **TM5** (`DDR5 Ryzen3D`, 4+ cycles): `0` errors · **AIDA64** (`FCLK 2000`): `63927 / 89154 / 63202 MB/s`, `67.2 ns` |

</details>

</details>

---

## FAQ

- **Will this overwrite my existing keybinds?**  
  Yes, `autoexec.cfg` runs `unbindall` before loading the 13 modules to avoid legacy CS:GO bind conflicts. Back up your existing `cfg` folder before extracting if needed.
- **Do keybinds work if my OS keyboard layout is set to Russian or another language?**  
  Yes. All binds in [`autoexec/keybinds.cfg`](autoexec/keybinds.cfg) use hardware `scancode` mapping, so layout switching never breaks controls.
- **How do I adjust sensitivity or crosshair settings?**  
  Edit [`autoexec/mouse_sensitivity.cfg`](autoexec/mouse_sensitivity.cfg) or [`autoexec/crosshair.cfg`](autoexec/crosshair.cfg) in any text editor, save, and type `ae` in the CS2 console.
- **Is this safe for Premier and Faceit?**  
  Yes. The pack uses only standard Source 2 console commands with no external software or memory modification. Practice-only commands (`knife`, `toggleNoclip`) require `sv_cheats 1` on local servers.

---

## Search Tags (Topics)

`cs2-autoexec` · `cs2-config` · `counter-strike-2` · `cs2-cfg-2026` · `subtick-config` · `zero-input-lag` · `crisp-eq` · `crosshair` · `faceit` · `premier` · `jumpthrow` · `keybinds` · `source-2` · `nexcorepc` · `vektor010`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ If this repository helped your setup — drop a [Star](https://github.com/Vektor010/cs2-autoexec/stargazers) and join our [Telegram](https://t.me/nexcorepc/) community!**  
Released under the **[MIT License](LICENSE)**.

</div>
