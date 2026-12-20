# Changelog

All notable changes to **CS2 Competitive Autoexec 2026** are documented in this file.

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
