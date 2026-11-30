<p align="right">
  <a href="README.md"><b>🇷🇺 Русский</b></a> &bull; <b>🇺🇸 English</b>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/cs2_banner.gif" alt="CS2 Competitive Autoexec 2026 Animated Banner" width="100%"/>
</p>

<h1 align="center">⚡ CS2 Competitive Autoexec 2026</h1>

<p align="center">
  <b>Tournament-grade modular competitive configuration pack for Counter-Strike 2.</b><br/>
  <i>The Ultimate Competitive CS2 Autoexec · Esports Settings (donk, ZywOo, sh1ro, m0NESY) · Sub-Tick Precision · Zero Input Lag · Smart Keybinds Hub · Premier & Faceit Ready.</i>
</p>

<p align="center">
  <a href="https://github.com/Vektor010/cs2-autoexec/releases/latest"><img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_download.svg" alt="Download autoexec.zip" height="38"/></a>&nbsp;&nbsp;
  <a href="https://github.com/Vektor010/cs2-autoexec/stargazers"><img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_star.svg" alt="Star on GitHub" height="38"/></a>&nbsp;&nbsp;
  <a href="https://t.me/nexcorepc" target="_blank"><img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_telegram.svg" alt="Telegram: NexCore" height="38"/></a>&nbsp;&nbsp;
  <a href="https://www.youtube.com/@Skylake159" target="_blank"><img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_youtube.svg" alt="YouTube: Skylake" height="38"/></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Game-Counter--Strike%202-EA580C?style=flat&logo=counter-strike&logoColor=white" alt="CS2"/>
  <img src="https://img.shields.io/github/v/release/Vektor010/cs2-autoexec?color=16A34A&label=Release&logo=github&style=flat" alt="Release"/>
  <img src="https://img.shields.io/badge/Engine-Source%202%20Sub--Tick-0284C7?style=flat" alt="Source 2"/>
  <img src="https://img.shields.io/badge/Latency-Zero%20Input%20Lag-EC4899?style=flat" alt="Zero Lag"/>
  <img src="https://img.shields.io/badge/Audio-Crisp%20EQ%20Footsteps-10B981?style=flat" alt="Crisp EQ"/>
  <img src="https://img.shields.io/badge/Display-540Hz%20%7C%20360Hz-9333EA?style=flat" alt="Display"/>
  <img src="https://img.shields.io/badge/License-MIT-64748B?style=flat" alt="License"/>
</p>

<p align="center">
  <a href="#-quick-install-30-seconds">🚀 Quick Start</a> &bull;
  <a href="#-smart-competitive-binds">⌨️ Smart Binds</a> &bull;
  <a href="#-modular-config-structure">🗂️ Structure</a> &bull;
  <a href="https://t.me/nexcorepc">💬 Telegram Community</a>
</p>

---

## 🌟 Esports Highlights

Tuned for **Premier** and **Faceit** competition based on pro-scene setups (**donk**, **ZywOo**, **sh1ro**, **m0NESY**):

* 🚀 **Max FPS & Zero Input Lag:** `engine_no_focus_sleep 0`, `cl_net_buffer_ticks 0`, `battery_saver false`, and `rate 1000000` for consistent frame pacing and snappy mouse feel.
* 🎧 **Crisp EQ Footsteps Audio:** **Crisp EQ** profile highlights enemy footsteps and pin pulls over explosion bass, with `snd_surround_speakers 0`, `snd_steamaudio_enable_perspective_correction false`, muted lobby/menu music, calibrated 10s bomb warning (`0.0144`), silent 21-step volume mixer (`=` / `-` and `Numpad +` / `-`), and `End` mute/restore of the last chosen level.
* 🎯 **Tournament Crosshair & Scope Fixes:** High-contrast red `Static Cross 2/2/0` with center dot (`cl_crosshairsize 2`, `cl_crosshairthickness 2`, `cl_crosshairgap 0`), no outline, `cl_crosshair_friendly_warning 0`, restored **AUG / SG 553** zoom dot (`cl_ironsight_dot_scale 1`), crisp AWP scope lines, and live `1-px` crosshair sizing on arrow keys.
* ⌨️ **Smart Competitive Binds:**
  * 💣 **Instant C4 Drop (`C`):** Drop C4 smoothly without pulling it out.
  * 🤸 **Jumpthrow (`Space + K`, sh1ro scheme):** Reliable thumb jumpthrow without key conflicts.
  * 💉 **Healthshot (`X`):** Quick switch to `slot12`.
  * 🔄 **Anatomical `Shift / Ctrl` Inversion:** Crouch on long `Left Shift`, walk on `Left Ctrl`.
  * 🔇 **Quick Mute (`End`)**, **Clutch Mode (`F5`)**, **Console Clear (`Home`)**, **Ignore Radio (`Delete`)**
  * 📸 **Clean HUD Toggle (`F8`)**, **SDR Network Telemetry (`F9`)**, **Instant Buy Refund (`Backspace`)**
* 🗺️ **Radar & Minimal HUD:** Dynamic radar zoom (`MOUSE4`, `0.35 ↔ 0.70`) and compact 5-player HP cards.
* 💬 **Friendly-Savage Coach Chat (`F10`):** 30 aligned polite bot/Aim Botz coaching lines safe for VAC Trust Factor.

---

## 🚀 Quick Install (30 Seconds)

1. Download [**`autoexec.zip`**](https://github.com/Vektor010/cs2-autoexec/releases/latest) and extract its contents to:
   ```text
   <SteamLibrary>\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\
   ```
2. Set Steam Launch Options:
   ```text
   -novid -nojoy +exec autoexec
   ```
3. Verify in the CS2 console (`~`):
   ```text
   ae
   ```

---

## ⌨️ Smart Competitive Binds

<p align="center">
  <img src="https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/cs2_smart_binds.png" alt="CS2 Smart Keybinds Tactical Setup" width="100%"/>
</p>

| Key | Command / Alias | Action |
| :--- | :--- | :--- |
| **`Left Shift`** | `+duck` | Crouch (ergonomic inversion) |
| **`Left Ctrl`** | `+sprint` | Slow Walk |
| **`Space`** | `+jump` | Jump (`MWHEELUP` / `MWHEELDOWN` switch weapons) |
| **`C`** | `+bomb-drop` | Instant C4 drop |
| **`X`** | `slot12` | Quick Healthshot |
| **`K`** | `-attack` | Jumpthrow release (`Space + K` sh1ro scheme) |
| **`↑` / `↓`** | `incrementvar cl_crosshairsize` | Adjust crosshair length (`1 px` step) |
| **`←` / `→`** | `incrementvar cl_crosshairgap` | Adjust crosshair gap (`1 px` step) |
| **`MOUSE4` / `MOUSE5`** | `cl_radar_scale` / `voiceToggle` | Dynamic radar zoom / toggle team voice |
| **`=` / `-`** | `volumeUp` / `volumeDown` | Silent 5% quadratic volume mixer (also `Numpad +/-`) |
| **`End` / `Home`** | `mute_toggle` / `clear` | Mute with level restore / clear console |
| **`J` / `U`** | `buy vest` / `buy vesthelm` | Fast armor buy (`;` `L` `'` `I` `O` rifles, `P` `,` `/` `.` pistols/SMG) |
| **`Backspace`** | `refundAll` | Refund round purchases during freeze time |
| **`F5` / `F8` / `F9` / `F10`** | `clutch` / `cl_drawhud` / `net` / `tt` | Clutch mode / clean screenshot HUD / SDR stats / coach chat |

---

## 🗂️ Modular Config Structure

```text
cs2-autoexec/
├── autoexec.cfg                 # Main loader (startup clear + printMsg, zero splitscreen bloat)
├── knifeMenu.cfg                # Interactive custom knife selector
├── autoexec/                    # Modular config files (aliases, audio, buybinds, crosshair, game, hud, keybinds, mouse_sensitivity, network, printMsg, trash_talk, video, viewmodel)
└── gamemodes/                   # Local practice configs (1v1, bhop, competitive, demo_viewer, kz, practice, vanilla_kz)
```

---

<div align="center">

### 📣 Telegram Community — **NexCore PC**

[![Telegram](https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_telegram.svg)](https://t.me/nexcorepc)&nbsp;&nbsp;&nbsp;&nbsp;
[![YouTube](https://raw.githubusercontent.com/Vektor010/cs2-autoexec/main/assets/btn_youtube.svg)](https://www.youtube.com/@Skylake159)

Patch updates, Windows latency tweaks, drivers & CS2 benchmarks: **[https://t.me/nexcorepc](https://t.me/nexcorepc)**

</div>

---

## 🏷️ Search Tags

`cs2-autoexec` `cs2-config` `counter-strike-2` `subtick-config` `jumpthrow-bind` `esports-cs2` `faceit-config` `premier-cs2` `donk-settings` `zero-input-lag` `nexcorepc` `vektor010`
