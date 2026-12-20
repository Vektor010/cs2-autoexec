<p align="right">
  <a href="README.md"><b>🇷🇺 Русский</b></a> &nbsp;&bull;&nbsp; <b>🇺🇸 English</b>
</p>

<div align="center">

<img src="assets/cs2_banner.gif" alt="CS2 Competitive Autoexec 2026 — Animated Banner" width="100%"/>

<br/><br/>

<img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&weight=700&size=28&duration=2800&pause=900&color=00F5FF&center=true&vCenter=true&width=820&lines=CS2+COMPETITIVE+AUTOEXEC+v1.3.1;ZERO+INPUT+LAG+%C2%B7+SUB-TICK+PRECISION;650%2B+FPS+%C2%B7+CRISP+EQ+%C2%B7+SMART+KEYBINDS;PREMIER+%26+FACEIT+TOURNAMENT+CONFIG" alt="Typing SVG"/>

# ⚡ CS2 Competitive Autoexec 2026

**Modular tournament-grade Counter-Strike 2 configuration pack — extract, launch, play.**<br/>
<i>Built for Premier and Faceit inspired by pro setups (<b>donk, ZywOo, sh1ro, m0NESY</b>): minimal input lag, crisp footstep audio, static crosshair 2/2/0, and conflict-free scancode keybinds.</i>

<br/>

<a href="https://github.com/Vektor010/cs2-autoexec/releases/latest"><img src="assets/btn_download.svg" alt="Download autoexec.zip" height="40"/></a>&nbsp;&nbsp;
<a href="https://github.com/Vektor010/cs2-autoexec/stargazers"><img src="assets/btn_star.svg" alt="Star on GitHub" height="40"/></a>&nbsp;&nbsp;
<a href="https://t.me/nexcorepc" target="_blank"><img src="assets/btn_telegram.svg" alt="Telegram: NexCore" height="40"/></a>&nbsp;&nbsp;
<a href="https://www.youtube.com/@Skylake159" target="_blank"><img src="assets/btn_youtube.svg" alt="YouTube: Skylake" height="40"/></a>

<br/><br/>

[![Release](https://img.shields.io/badge/Release-v1.3.1-16A34A?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Vektor010/cs2-autoexec/releases/latest)
[![Game](https://img.shields.io/badge/CS2-Source_2_Sub--Tick-EA580C?style=for-the-badge&logo=counter-strike&logoColor=white)](#)
[![Latency](https://img.shields.io/badge/Input_Lag-Zero_Buffer-0284C7?style=for-the-badge)](#)
[![Audio](https://img.shields.io/badge/Audio-Crisp_EQ-10B981?style=for-the-badge)](#)
[![Competitive](https://img.shields.io/badge/Mode-Premier_%7C_Faceit-9333EA?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-MIT-475569?style=for-the-badge)](#)

<br/>

[🚀 Quick Install](#-quick-install-30-seconds) &nbsp;&bull;&nbsp;
[🧠 Architecture](#-modular-architecture) &nbsp;&bull;&nbsp;
[🎯 Crosshair](#-1-crosshair--optics) &nbsp;&bull;&nbsp;
[⌨️ Keybinds](#-2-smart-competitive-binds) &nbsp;&bull;&nbsp;
[💬 Telegram NexCore PC](https://t.me/nexcorepc)

</div>

---

> [!TIP]
> **First time using an autoexec in CS2?** Every bind uses hardware `scancode` mapping so layout switching (`EN` / `RU` / `EU`) never breaks controls, and all 13 modules are cleanly commented inside `autoexec/`.

---

## 🌟 Esports Highlights

* 🚀 **Zero Input Buffer:** `engine_no_focus_sleep 0`, `engine_low_latency_sleep_after_client_tick false`, `cl_net_buffer_ticks 0`, `battery_saver false`, `joystick 0`, `rate "1000000"`, plus `cl_disable_ragdolls 1`, `cl_autohelp 0`, `demo_flush 0`, `r_drawparticles 0`.
* 🧹 **Clean 2026 CS2 Syntax:** Removed dead CS:GO leftovers (`cl_usenewbob`, `snd_mixahead`, legacy crosshair variables, `<unbound>` string binds) and unnecessary `host_writeconfig` cloud-save spam; startup console clears cleanly via `clear`.
* 🎧 **Crisp EQ Footstep Audio:** `snd_headphone_eq 1` (Crisp), `snd_surround_speakers 0`, `snd_steamaudio_enable_perspective_correction false`, muted menu/map background (`0%`), calibrated 10s bomb warning (`0.0144`), silent 21-step volume mixer (<kbd>=</kbd> / <kbd>-</kbd> and <kbd>Numpad +</kbd> / <kbd>-</kbd>), plus <kbd>End</kbd> mute/restore of your last active volume.
* 🎯 **Tournament Crosshair + Live Arrow Tuning:** Static red `2/2/0` with center dot, no outline, `cl_crosshair_friendly_warning 0`, restored **AUG / SG 553** zoom dot, sharp AWP scope lines, and instant `1 px` length/gap tuning on <kbd>↑</kbd> <kbd>↓</kbd> <kbd>←</kbd> <kbd>→</kbd>.
* ⌨️ **Conflict-Free Competitive Binds:** <kbd>Left Shift</kbd> crouch, <kbd>Left Ctrl</kbd> walk, <kbd>C</kbd> instant bomb drop, <kbd>X</kbd> healthshot, <kbd>Space</kbd> + <kbd>K</kbd> sh1ro jumpthrow, <kbd>Backspace</kbd> round refund.
* 💬 **Friendly-Savage Coach Chat (<kbd>F10</kbd>):** 30 aligned sarcastic *Aim Botz* / Silver coaching lines safe for VAC Trust Factor.

---

---

## 🏆 Benchmark Record (`1920x1440`) & What NOT to Enable

<div align="center">
  <img src="assets/cs2_vprof_1122fps.png" alt="CS2 Benchmark 1122.2 FPS Avg / 425.0 P1" width="100%"/>
</div>

<br/>

Tested on **RTX 5080 + Ryzen 7 9850X3D** at **`1920x1440`** (`fpsheaven` / `BY ANGEL`, 120s, 134,285 frames):

| Stage | Avg FPS | 1% Low (`P1`) | `FrameTotal` (`Avg / P99`) |
| :--- | :---: | :---: | :---: |
| Baseline (Borderless + Reflex Boost) | `1018.3` | `394.2` | `0.98 / 2.54 ms` |
| Exclusive Fullscreen + Reflex Off + Engine Tune | `1096.0` | `389.5` | `0.91 / 2.57 ms` |
| **Final: NVIDIA Profile + App-Controlled AF** | **`1122.2`** | **`425.0`** | **`0.89 / 2.35 ms`** |

### ❌ Settings You MUST Keep Disabled (to Avoid FPS & P1 Drops)
1. **NVIDIA Reflex (`r_low_latency 2` On+Boost) — Keep `0` (Off)!** At 900–1100+ FPS, Reflex inserts `LowLatencySleep` pauses (up to `0.55–0.60 ms`/frame) that throttle both Avg FPS and 1% Low.
2. **`engine_low_latency_sleep_after_client_tick` — Keep `false`!** Leaving CS2's default pacing yields higher Avg and cleaner P99 frametimes (`2.35 ms`).
3. **Borderless Windowed (`nowindowborder 1`) — Always use Exclusive Fullscreen (`nowindowborder 0`)!** Saves ~75+ Avg FPS.
4. **Forced `16x AF` / `Quality` Texture Filtering in Driver — Keep `High performance (20)` + `Anisotropic filtering mode = Application-controlled (0)`!** Prevents driver overhead while letting you pick `4x`/`8x` inside CS2 so angled surfaces stay sharp.
5. **VSync & Global G-SYNC — Force Off!** Prevents 240 FPS caps and input lag (`fps_max 0`).

### ⚡ Full System Stack Behind This Benchmark
A game config alone cannot hit `1122.2 FPS / 425.0 P1` if Windows background services and power-saving timers throttle the CPU/GPU. Full optimization stack used in this test:
- 🚀 **[Win11 Gaming & Latency Optimizer](https://github.com/Vektor010/windows-11-gaming-optimizer)** — Windows 11 gaming & low-latency optimizer (PCIe/GPU MSI mode, `MMCSS Games` priorities, USB/NVMe anti-sleep, telemetry cleanup, `NV-Global-Gaming.nip`, firewall/anti-cheat safe).
- 🎛️ **[MSI Afterburner & RTSS Suite](https://github.com/Vektor010/msi-afterburner-rtss)** — automated **RTX 5080** undervolting, anti-cheat safe RTSS exclusions for CS2 (`EnableHooking=0`), and low-latency NVIDIA driver profile.
- 🧠 **BIOS, RAM & PBO Tuning (ZenTimings + Curve Optimizer):** MSI MPG X870E EDGE TI WIFI (`1.A93`), FMax `5650 MHz`, per-core PBO CO (`-12/-4/-14/-7/-13/-13/-18/-16`), 64 GB DDR5 `6000 MT/s` 1:1 (`MCLK=UCLK=3000`, `FCLK=2000`), `CL28-36-36-40-76` `1T`, `GDM Off`, `PwrDwn Off`, `tRFC 360`, `tREFI 65535`, `Nitro 1/2/1`.

![BIOS, RAM & PBO Timings (ZenTimings + Ryzen SDT)](assets/bios_ram_pbo_timings.png)

---

## 🚀 Quick Install (30 Seconds)

1. Download **`autoexec.zip`** from [**Releases (Latest v1.3.1)**](https://github.com/Vektor010/cs2-autoexec/releases/latest).
2. Extract its contents directly into your CS2 `cfg\` folder:
   ```text
   <SteamLibrary>\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\
   ```
3. Add Steam Launch Options:
   ```text
   -novid -nojoy -full -forcenovsync +exec autoexec
   ```
4. Launch CS2, open console (<kbd>~</kbd>), and type `ae` to verify the loaded layout panel.

---

## 🧠 Modular Architecture

```mermaid
flowchart LR
    A["autoexec.cfg<br/>(Entry + unbindall)"] --> B["Engine & Net<br/>video · network · game"]
    A --> C["Audio & Chat<br/>audio · trash_talk"]
    A --> D["Aim & HUD<br/>crosshair · hud · viewmodel · mouse"]
    A --> E["Controls & Buy<br/>aliases · keybinds · buybinds"]
    B & C & D & E --> F["clear + printMsg.cfg<br/>(Clean Console Summary)"]
    F -.->|"Console Shortcuts"| G["gamemodes/ + knifeMenu<br/>prac · warmup · kz · bhop · 1v1"]
```

---

## 🎯 1. Crosshair & Optics

```text
crosshair 1; cl_crosshairstyle 4; cl_crosshairdot 1; cl_crosshairsize 2; cl_crosshairthickness 2; cl_crosshairgap 0; cl_crosshair_drawoutline 0; cl_crosshair_t 0; cl_crosshair_recoil 0; cl_crosshairalpha 255; cl_crosshaircolor_r 255; cl_crosshaircolor_g 0; cl_crosshaircolor_b 0; cl_crosshair_sniper_width 1; cl_sniper_show_inaccuracy 0; cl_ironsight_usecrosshaircolor 1; cl_ironsight_dot_scale 1; cl_crosshair_friendly_warning 0
```

---

## ⌨️ 2. Smart Competitive Binds

<div align="center">
  <img src="assets/cs2_smart_binds.png" alt="CS2 Smart Keybinds Tactical Setup" width="100%"/>
</div>

| Key | Command / Alias | Action |
| :--- | :--- | :--- |
| <kbd>Left Shift</kbd> / <kbd>Left Ctrl</kbd> | `+duck` / `+sprint` | Ergonomic Crouch / Slow Walk inversion |
| <kbd>Space</kbd> | `+jump` | Competitive jump (`MWHEELUP` / `MWHEELDOWN` swap weapons) |
| <kbd>C</kbd> / <kbd>X</kbd> | `+bomb-drop` / `slot12` | Instant C4 drop / Healthshot |
| <kbd>Space</kbd> + <kbd>K</kbd> | `-attack` | Jumpthrow release (`sh1ro` scheme) |
| <kbd>↑</kbd> <kbd>↓</kbd> / <kbd>←</kbd> <kbd>→</kbd> | `cl_crosshairsize` / `gap` | Live `±1 px` crosshair length & gap adjustment |
| <kbd>Z</kbd> / <kbd>V</kbd> / <kbd>6</kbd> / <kbd>7</kbd> | `Smoke` / `HE` / `Molly` / `Decoy` | Instant grenade slots (auto-buy on `6` and `7`) |
| <kbd>MOUSE4</kbd> / <kbd>MOUSE5</kbd> | `cl_radar_scale` / `voiceToggle` | Radar zoom (`0.35 ↔ 0.70`) / toggle team voice |
| <kbd>=</kbd> / <kbd>-</kbd> (<kbd>Num +/-</kbd>) | `volumeUp` / `volumeDown` | Silent 5% quadratic volume mixer |
| <kbd>End</kbd> / <kbd>Home</kbd> | `mute_toggle` / `clear` | Mute with volume restore / clear console |
| <kbd>J</kbd> / <kbd>U</kbd> | `buyVest` / `buyVestHelm` | Quick Kevlar / Kevlar + Helmet (`;` `L` `'` `I` `O` rifles, `P` `,` `/` `.` pistols/SMG) |
| <kbd>Backspace</kbd> / <kbd>Delete</kbd> | `refundAll` / `ignorerad` | Refund purchases / ignore radio spam |
| <kbd>F5</kbd> / <kbd>F8</kbd> / <kbd>F9</kbd> / <kbd>F10</kbd> | `clutch` / `cl_drawhud` / `net` / `tt` | Clutch mute / clean HUD / SDR telemetry / coach chat |

---

## ⭐ Support the Project

> [!IMPORTANT]
> If this pack improves your CS2 consistency, leave a **Star** in the top-right corner so other players can discover verified configs easily!

<div align="center">
  <a href="https://github.com/Vektor010/cs2-autoexec/stargazers"><img src="assets/btn_star.svg" alt="Star on GitHub" height="42"/></a>
</div>

---

## 🌐 Telegram Community — **NexCore PC**

<div align="center">
  <a href="https://t.me/nexcorepc" target="_blank"><img src="assets/btn_telegram.svg" alt="Telegram: NexCore" height="40"/></a>&nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://www.youtube.com/@Skylake159" target="_blank"><img src="assets/btn_youtube.svg" alt="YouTube: Skylake" height="40"/></a>
</div>

Patch updates, Windows latency tweaks, drivers & CS2 benchmarks: **[https://t.me/nexcorepc](https://t.me/nexcorepc)** &bull; **[YouTube @Skylake159](https://www.youtube.com/@Skylake159)**

---

## 🏷️ Search Tags

`cs2-autoexec` `cs2-config` `counter-strike-2` `cs2-cfg-2026` `subtick-config` `jumpthrow-bind` `esports-cs2` `faceit-config` `premier-cs2` `donk-settings` `sh1ro-settings` `zero-input-lag` `crisp-eq` `aim-botz` `nexcorepc` `vektor010`
