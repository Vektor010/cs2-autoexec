<p align="right">
  <b>🇷🇺 Русский</b> &nbsp;&bull;&nbsp; <a href="README_EN.md"><b>🇺🇸 English</b></a>
</p>

<div align="center">

<img src="assets/cs2_banner.gif" alt="CS2 Competitive Autoexec 2026 — Animated Banner" width="100%"/>

<br/><br/>

<img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&weight=700&size=28&duration=2800&pause=900&color=00F5FF&center=true&vCenter=true&width=820&lines=CS2+COMPETITIVE+AUTOEXEC+v1.3.1;ZERO+INPUT+LAG+%C2%B7+SUB-TICK+PRECISION;650%2B+FPS+%C2%B7+CRISP+EQ+%C2%B7+SMART+KEYBINDS;PREMIER+%26+FACEIT+TOURNAMENT+CONFIG" alt="Typing SVG"/>

# ⚡ CS2 Competitive Autoexec 2026

**Модульный турнирный конфиг для Counter-Strike 2 с нуля под ключ — скачал, закинул в `cfg`, играешь.**<br/>
<i>Выверен под Premier и Faceit на базе сетапов про-сцены (<b>donk, ZywOo, sh1ro, m0NESY</b>): минимум задержки ввода, чистый звук шагов, идеальный статический прицел и удобная раскладка без конфликтов кнопок.</i>

<br/>

<a href="https://github.com/Vektor010/cs2-autoexec/releases/latest"><img src="assets/btn_download.svg" alt="Скачать autoexec.zip" height="40"/></a>&nbsp;&nbsp;
<a href="https://github.com/Vektor010/cs2-autoexec/stargazers"><img src="assets/btn_star.svg" alt="Поставить звезду" height="40"/></a>&nbsp;&nbsp;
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

[🚀 Установка за 30 секунд](#-быстрая-установка-для-новичков-30-секунд) &nbsp;&bull;&nbsp;
[🧠 Архитектура конфига](#-проектирование-и-архитектура-модулей) &nbsp;&bull;&nbsp;
[🎯 Прицел и оптика](#-1-прицел-и-оптика-crosshair--optics) &nbsp;&bull;&nbsp;
[⌨️ Все горячие клавиши](#-2-управление-и-тактические-бинды) &nbsp;&bull;&nbsp;
[💬 Telegram NexCore PC](https://t.me/nexcorepc)

</div>

---

> [!TIP]
> **Новичок в CS2 и впервые ставишь конфиг?** Ничего настраивать вручную не нужно: все 13 модулей работают «из коробки» на любой раскладке клавиатуры (`RU` / `EN`) через аппаратные `scancode`. Если что-то захочется поменять под себя — каждый файл в папке `autoexec/` подписан понятным русским языком.

---

## 🌟 Почему этот конфиг лучше обычных «сборок с YouTube»

* 🚀 **Нулевая буферизация ввода (`Zero Input Lag`):** `engine_no_focus_sleep 0`, `engine_low_latency_sleep_after_client_tick false`, `cl_net_buffer_ticks 0`, `battery_saver false`, `joystick 0`, `rate "1000000"`, а также `cl_disable_ragdolls 1`, `cl_autohelp 0`, `demo_flush 0`, `r_drawparticles 0` — убраны скрытые паузы кадра и лишняя нагрузка на CPU.
* 🧹 **100% валидность под CS2 2026:** вычищены все мёртвые команды из CS:GO (`cl_usenewbob`, `snd_mixahead`, устаревшие переменные прицела и `<unbound>`-бинды), удалён лишний `host_writeconfig`, а `clear` очищает стартовый шум движка при запуске.
* 🎧 **Кристальный звук без кликов и искажений:** пресет **Crisp EQ** (`snd_headphone_eq 1`), жёсткое стерео (`snd_surround_speakers 0`), отключение «плавающей» перспективы (`snd_steamaudio_enable_perspective_correction false`), тихая музыка меню (`0%`) и аккуратный 10-секундный таймер бомбы (`12%`). Тихий 21-ступенчатый микшер громкости на <kbd>=</kbd> / <kbd>-</kbd> (и <kbd>Numpad +</kbd> / <kbd>-</kbd>) + <kbd>End</kbd> для мута с возвратом твоей громкости!
* 🎯 **Идеальный красный крест `2/2/0` + точка + регулировка стрелками:** без обводки, с фиксом точки прицела в зуме **AUG / SG 553**, чёткими линиями **AWP** и подстройкой размера/зазора прямо в матче на <kbd>↑</kbd> <kbd>↓</kbd> <kbd>←</kbd> <kbd>→</kbd> с шагом `1 px`.
* ⌨️ **Удобная раскладка без конфликтов:** <kbd>Left Shift</kbd> = присесть, <kbd>Left Ctrl</kbd> = тихий шаг, <kbd>C</kbd> = мгновенный сброс бомбы без доставания в руки, <kbd>X</kbd> = мед-шприц, <kbd>Space</kbd> + <kbd>K</kbd> = стабильный Jumpthrow (схема sh1ro).
* 💬 **«Добрый» трэш-ток на <kbd>F10</kbd>:** 30 вежливо-язвительных советов сильверам пойти в *Aim Botz* — выводит соперников из себя, не нарушая правил и не портя Trust Factor.

---

---

## 🏆 Рекордный тест FPS (`1920x1440`) и что НЕЛЬЗЯ включать

<div align="center">
  <img src="assets/cs2_vprof_1122fps.png" alt="CS2 Benchmark 1122.2 FPS Avg / 425.0 P1" width="100%"/>
</div>

<br/>

Тест проведён на **RTX 5080 + Ryzen 7 9850X3D** в разрешении **`1920x1440`** (карта `fpsheaven` / `BY ANGEL`, 120 секунд, 134 285 кадров):

| Этап настройки | Средний FPS (`Avg`) | 1% Low (`P1`) | `FrameTotal` (`Avg / P99`) |
| :--- | :---: | :---: | :---: |
| До оптимизации (Окно без рамки + Reflex Boost) | `1018.3` | `394.2` | `0.98 / 2.54 мс` |
| Чистый полный экран + Reflex Выкл + движок CS2 | `1096.0` | `389.5` | `0.91 / 2.57 мс` |
| **Финал: профиль NVIDIA + выбор анизотропки от игры** | **`1122.2`** | **`425.0`** | **`0.89 / 2.35 мс`** |

### ❌ Что НЕЛЬЗЯ включать (и почему это режет FPS / P1)
1. **NVIDIA Reflex (`r_low_latency` = `Вкл + Усиление` / `2`) — ВЫКЛЮЧИТЬ (`0`)!**  
   На мощных видеокартах при `900–1100+ FPS` режим Reflex (`+ Boost`) вставляет искусственную паузу `LowLatencySleep` (до `0.55–0.60 мс` на каждый кадр), принудительно тормозя процессор и видеокарту. Отключение Reflex сразу убирает `LowLatencySleep` и заметно поднимает средний FPS и стабильность.
2. **`engine_low_latency_sleep_after_client_tick true` — ОСТАВЛЯТЬ `false`!**  
   Эта команда переносит микропаузу ожидания кадра на момент после расчёта тика. При высоком FPS без Reflex она только мешает движку — стандарт CS2 (`false`) даёт более высокий и ровный фреймтайм.
3. **Режим экрана «Полноэкранный в окне» (`nowindowborder 1`) — СТАВИТЬ ТОЛЬКО «Полный экран» (`nowindowborder 0`)!**  
   Оконный режим без рамки добавляет лишний слой композитора DWM и съедает **~75+ FPS** среднего результата.
4. **Принудительная анизотропная фильтрация `16x` и `Texture filtering - Quality` в драйвере NVIDIA!**  
   В профиле драйвера **нельзя** навязывать `16x AF` на весь ПК и качество текстур `Quality`. Правильная схема: в драйвере (`NV-Global-Gaming.nip`) ставить **`Texture filtering - Quality = High performance` (`20`)** и **`Anisotropic filtering mode = Управление от приложения` (`0`)** — тогда не будет лишней нагрузки, а в самой CS2 можно спокойно поставить `4x` или `8x`, чтобы пол и стены под углом не превращались в пиксели.
5. **Вертикальная синхронизация (`VSync`) и глобальный `G-SYNC` — ВЫКЛЮЧИТЬ!**  
   Любой `VSync` ограничивает FPS частотой монитора (`240 Hz` и т.п.) и добавляет инпут-лаг. В драйвере должно быть `Vertical Sync = Force off`, `G-SYNC = Off`, а в игре `fps_max 0`.

### ⚡ На чём держится такой результат (Оптимизация Windows и GPU)
Один только конфиг CS2 не даст `1122.2 FPS / 425.0 P1`, если система перегружена фоновыми службами и энергосбережением. Для достижения максимального FPS и минимального инпут-лага использовался полный стек моих инструментов:
- 🚀 **[Win11 Gaming & Latency Optimizer](https://github.com/Vektor010/windows-11-gaming-optimizer)** — главный оптимизатор Windows 11 для игр (перевод PCIe/GPU на MSI-прерывания, приоритеты `MMCSS Games`, отключение энергосбережения USB/NVMe, очистка телеметрии и фоновых служб, игровой профиль драйвера `NV-Global-Gaming.nip`, сохранение работы брандмауэра и античитов).
- 🎛️ **[MSI Afterburner & RTSS Suite](https://github.com/Vektor010/msi-afterburner-rtss)** — автоматический андервольтинг **RTX 5080**, оверлей с безопасными исключениями для CS2 (`EnableHooking=0`) и профиль драйвера NVIDIA.
- 🧠 **Настройки BIOS, ОЗУ и PBO (ZenTimings + Curve Optimizer):**
  - **Плата / BIOS:** MSI MPG X870E EDGE TI WIFI (`1.A93` / AGESA 1.3.0.1d), FMax `5650 MHz`, PBO Curve Optimizer поядерно (`-12 / -4 / -14 / -7 / -13 / -13 / -18 / -16`).
  - **ОЗУ:** 64 GB DDR5 `6000 MT/s` 1:1 (`MCLK=UCLK=3000`, `FCLK=2000`), первичные `CL28-36-36-40-76` `1T`, `GDM Disabled`, `Power Down Disabled`, `tRFC 360`, `tREFI 65535`, `Nitro 1/2/1`.

![BIOS, ОЗУ и PBO тайминги (ZenTimings + Ryzen SDT)](assets/bios_ram_pbo_timings.png)

---

## 🚀 Быстрая установка (для новичков за 30 секунд)

### Шаг 1 — Скачай готовый архив
Перейди в **[Releases (Latest v1.3.1)](https://github.com/Vektor010/cs2-autoexec/releases/latest)** и скачай файл **`autoexec.zip`**.

### Шаг 2 — Распакуй в папку `cfg` игры
Содержимое архива (`autoexec.cfg`, `knifeMenu.cfg`, папки `autoexec/` и `gamemodes/`) скопируй по пути:

```text
<Диск>\SteamLibrary\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\
```

> [!NOTE]
> Внутри папки `cfg\` у тебя должны оказаться файл `autoexec.cfg` и папка `autoexec\` рядом с ним (а не `cfg\autoexec\autoexec.cfg`).

### Шаг 3 — Пропиши параметры запуска Steam
Открой **Steam** ➔ **Библиотека** ➔ ПКМ по **Counter-Strike 2** ➔ **Свойства** ➔ **Параметры запуска**:

```text
-novid -nojoy -full -forcenovsync +exec autoexec
```

### Шаг 4 — Проверь в игре
Запусти CS2, открой консоль клавишей <kbd>~</kbd> (<kbd>Ё</kbd>) и введи `ae` — на экране появится цветная шпаргалка со всеми кнопками.

---

## 🧠 Проектирование и архитектура модулей

Конфиг разбит на **13 независимых модулей** и **7 тренировочных режимов** — никаких конфликтов клавиш и свалки в одном файле:

```mermaid
flowchart LR
    A["autoexec.cfg<br/>(Точка входа + unbindall)"] --> B["Система и FPS<br/>video · network · game"]
    A --> C["Звук и Связь<br/>audio · trash_talk"]
    A --> D["Прицел и Экран<br/>crosshair · hud · viewmodel · mouse"]
    A --> E["Управление и Экономика<br/>aliases · keybinds · buybinds"]
    B & C & D & E --> F["clear + printMsg.cfg<br/>(Чистый старт и шпаргалка)"]
    F -.->|"Команды консоли"| G["gamemodes/ + knifeMenu<br/>prac · warmup · kz · bhop · 1v1"]
```

| Файл / Папка | Назначение |
| :--- | :--- |
| **`autoexec.cfg`** | Главный загрузчик: сбрасывает старые бинды (`unbindall`), подключает все 13 модулей, чистит консоль (`clear`) и выводит схему клавиш. |
| **`autoexec/aliases.cfg`** | Быстрые шорткаты консоли (`ae`, `prac`, `bhop`, `kz`, `vv`, `hax`, `rg`, `dc`, `q`) и алиасы `+bomb-drop`, `toggleNoclip`, `refundAll`. |
| **`autoexec/audio.cfg`** | `Crisp EQ`, `snd_surround_speakers 0`, `perspective_correction false`, отключение музыки, 21-ступенчатый микшер громкости (`=/-`) и умный `End` mute. |
| **`autoexec/buybinds.cfg`** | Быстрая покупка по слотам loadout + Numpad без пересечений с боевыми клавишами. |
| **`autoexec/crosshair.cfg`** | Красный статический крест `2/2/0` с точкой, настройка снайперских прицелов и фиксация точки в AUG / SG 553. |
| **`autoexec/game.cfg`** | `developer 0`, `joystick 0`, отключённый авто-съём глушителя (`cl_silencer_mode 0`), настройки снайперок и наблюдения. |
| **`autoexec/hud.cfg`** | Нецентрированный радар на всю карту (`0.40`), телеметрия по порогам просадок, `[` и `]` диагностика сети. |
| **`autoexec/keybinds.cfg`** | Вся соревновательная раскладка через `scancode` — работает одинаково в `RU` и `EN` раскладке, `0` конфликтов. |
| **`autoexec/mouse_sensitivity.cfg`** | `sensitivity "1.04"` (`832 eDPI` @ `800 DPI`, `~50.0 см/360°`), `zoom_sensitivity_ratio "1.00"`, `m_yaw 0.022`. |
| **`autoexec/network.cfg`** | `rate "1000000"`, `cl_net_buffer_ticks 0`, `cq_buffer_bloat_msecs_max 64`, отключение клиентского прогноза попаданий. |
| **`autoexec/trash_talk.cfg`** | `30` выровненных фраз вежливого тренера для сильверов на <kbd>F10</kbd>. |
| **`autoexec/video.cfg`** | `fps_max 0`, `fps_max_ui 240`, `r_fullscreen_gamma 2.06`, `engine_no_focus_sleep 0`, `r_player_visibility_mode 1`. |
| **`autoexec/viewmodel.cfg`** | Оптимальный вылет рук (`fov 68`, `x 2.5`, `y 2.0`, `z -2.0`) без устаревших команд. |
| **`gamemodes/` + `knifeMenu.cfg`** | Локальные конфиги тренировок (`prac`, `warmup`, `kz`, `lkz`, `bhop`, `vv`, `uidemo`) и меню ножей (`knife`). |

---

## 🎯 1. Прицел и оптика (Crosshair & Optics)

```text
crosshair 1; cl_crosshairstyle 4; cl_crosshairdot 1; cl_crosshairsize 2; cl_crosshairthickness 2; cl_crosshairgap 0; cl_crosshair_drawoutline 0; cl_crosshair_t 0; cl_crosshair_recoil 0; cl_crosshairalpha 255; cl_crosshaircolor_r 255; cl_crosshaircolor_g 0; cl_crosshaircolor_b 0; cl_crosshair_sniper_width 1; cl_sniper_show_inaccuracy 0; cl_ironsight_usecrosshaircolor 1; cl_ironsight_dot_scale 1; cl_crosshair_friendly_warning 0
```

| Параметр | Значение | Зачем это нужно |
| :--- | :---: | :--- |
| `cl_crosshairstyle` | `4` | Статический спортивный крест (не прыгает при стрельбе и беге) |
| `cl_crosshairsize` / `thickness` / `gap` | `2` / `2` / `0` | Компактный, идеально читается на светлых и тёмных картах |
| `cl_crosshairdot` | `1` | Центральная точка для точных тапов на дальней дистанции |
| `cl_crosshair_recoil` | `0` | Прицел остаётся в центре экрана, а не уезжает за отдачей |
| `cl_sniper_show_inaccuracy` | `0` | Чёткое перекрестие в зуме AWP / Scout без размытия |
| `cl_ironsight_dot_scale` | `1` | Фикс точки прицеливания в коллиматоре AUG / SG 553 |
| `cl_crosshair_friendly_warning` | `0` | Убирает мешающий индикатор при наведении на союзника |
| **Стрелки** <kbd>↑</kbd> <kbd>↓</kbd> / <kbd>←</kbd> <kbd>→</kbd> | `±1 px` | Регулировка длины (`cl_crosshairsize`) и зазора (`cl_crosshairgap`) прямо в раунде |

---

## ⌨️ 2. Управление и тактические бинды

<div align="center">
  <img src="assets/cs2_smart_binds.png" alt="Схема тактических биндов CS2" width="100%"/>
</div>

### Боевая раскладка, гранаты и движение

| Клавиша | Команда / Алиас | Действие |
| :--- | :--- | :--- |
| <kbd>Left Shift</kbd> | `+duck` | **Присесть** (анатомическая инверсия — снимает нагрузку с мизинца) |
| <kbd>Left Ctrl</kbd> | `+sprint` | **Тихий шаг** (Walk) |
| <kbd>Space</kbd> | `+jump` | **Прыжок** (на колёсике — `invprev` / `invnext`) |
| <kbd>C</kbd> | `+bomb-drop` | **Мгновенный сброс C4** под ноги или тиммейту |
| <kbd>X</kbd> | `slot12` | **Мед-шприц** (Healthshot) |
| <kbd>Space</kbd> + <kbd>K</kbd> | `-attack` | **Jumpthrow (схема sh1ro)** — стабильный бросок в прыжке |
| <kbd>Z</kbd> / <kbd>V</kbd> / <kbd>6</kbd> / <kbd>7</kbd> | `Smoke` / `HE` / `Molly` / `Decoy` | Мгновенный выбор нужной гранаты (с автопокупкой для `6` и `7`) |
| <kbd>H</kbd> | `switchhands` | Смена ведущей руки (левая / правая) |
| <kbd>MOUSE4</kbd> / <kbd>MOUSE5</kbd> | `Radar Zoom` / `voiceToggle` | Зум радара `0.35 ↔ 0.70` / вкл-выкл голосового чата |
| <kbd>Left Alt</kbd> | `+voicerecord` | Голосовой чат (Push-to-Talk) |

### Закупка, звук, телеметрия и тренировка

| Клавиша | Команда / Алиас | Действие |
| :--- | :--- | :--- |
| <kbd>J</kbd> / <kbd>U</kbd> | `buyVest` / `buyVestHelm` | Бронежилет / броня + шлем |
| <kbd>;</kbd> <kbd>L</kbd> <kbd>'</kbd> <kbd>I</kbd> <kbd>O</kbd> | `buyRifle0–4` | Быстрая покупка винтовок из Loadout |
| <kbd>P</kbd> <kbd>,</kbd> <kbd>/</kbd> <kbd>.</kbd> | `buyPistol` / `buyMidTier` | Покупка пистолетов и ПП/дробовиков |
| <kbd>F3</kbd> / <kbd>F4</kbd> / <kbd>Backspace</kbd> | `autobuy` / `rebuy` / `refundAll` | Автопокупка / повтор закупа / возврат во фризтайме |
| <kbd>=</kbd> / <kbd>-</kbd> (или <kbd>Num +/-</kbd>) | `volumeUp` / `volumeDown` | Тихий шаг громкости `±5%` по квадратичной шкале |
| <kbd>End</kbd> / <kbd>Home</kbd> | `mute_toggle` / `clear` | Полный мут с возвратом уровня / очистка консоли |
| <kbd>Delete</kbd> / <kbd>F5</kbd> | `ignorerad` / `clutch_mode_toggle` | Заглушить радио / мут тиммейтов в клатче до конца раунда |
| <kbd>F8</kbd> / <kbd>F9</kbd> | `cl_drawhud` / `net_connections_stats` | Скрыть HUD для скриншота / статистика SDR-маршрутов |
| <kbd>[</kbd> / <kbd>]</kbd> | `debug-hud` / `debug-console` | Телеметрия FPS & Loss на экран / сетевая сводка в консоль |
| <kbd>F10</kbd> / <kbd>N</kbd> | `tt` / `toggleNoclip` | Добрый трэш-ток сильверам / полёт `noclip` (`sv_cheats 1`) |

---

## 🛠️ Консольные команды для тренировок (`gamemodes/`)

Открой консоль <kbd>~</kbd> и введи короткую команду:
- `prac` — загрузка тренировочного сервера (бесконечные гранаты, траектории, `sv_cheats 1`)
- `warmup` — разминочный DM с мгновенным возрождением
- `kz` / `lkz` / `bhop` — режимы тренировки передвижения и стрейфов
- `vv` — настройка карты 1v1 • `uidemo` — удобный просмотр демок • `knife` — выдача ножей (`sv_cheats 1`)

---

## ⭐ Поддержка проекта

> [!IMPORTANT]
> **Помоги проекту расти:** нажми **Star (звёздочку)** в правом верхнем углу GitHub! Это напрямую двигает репозиторий в поиске и помогает другим игрокам находить проверенный конфиг без мусора из CS:GO.

<div align="center">
  <a href="https://github.com/Vektor010/cs2-autoexec/stargazers"><img src="assets/btn_star.svg" alt="Поставить звезду" height="42"/></a>
</div>

---

## 🌐 Сообщество и медиаресурсы — **NexCore PC**

<div align="center">
  <a href="https://t.me/nexcorepc" target="_blank"><img src="assets/btn_telegram.svg" alt="Telegram: NexCore" height="40"/></a>&nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://www.youtube.com/@Skylake159" target="_blank"><img src="assets/btn_youtube.svg" alt="YouTube: Skylake" height="40"/></a>
</div>

<br/>

* 💬 **[Telegram-канал и группа NexCore PC](https://t.me/nexcorepc)** — свежие обновления конфига под новые патчи CS2, твики Windows с низким input lag, драйверы и помощь по оптимизации ПК.
* 📺 **[YouTube-канал @Skylake159](https://www.youtube.com/@Skylake159)** — разборы задержки ввода, тесты производительности CS2 и настройка железа.

<div align="center">
  <sub>NexCore PC Ecosystem · Vektor010 · 2026</sub>
</div>

---

## 🏷️ Теги для поиска

`cs2-autoexec` `cs2-config` `counter-strike-2` `cs2-cfg-2026` `конфиг-кс2` `настройки-кс2-фпс` `прицел-кс2` `subtick-config` `jumpthrow-bind` `esports-cs2` `faceit-config` `premier-cs2` `donk-settings` `sh1ro-settings` `zero-input-lag` `crisp-eq` `aim-botz` `nexcorepc` `vektor010`
