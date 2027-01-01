<div align="center">

<img src="assets/cs2_hero_banner.ru.svg" width="100%" alt="CS2 Competitive Autoexec — модульный турнирный конфиг для Counter-Strike 2"/>

# CS2 Competitive Autoexec

**Модульный турнирный конфиг для Counter-Strike 2 на базе Source 2 Sub-Tick**  
*Минимальная задержка ввода, чистый звук шагов (Crisp EQ), статический прицел 2/2/0, 13 независимых модулей и 7 тренировочных режимов для Premier и Faceit.*

<br/>

[![Русский](https://img.shields.io/badge/%D0%AF%D0%B7%D1%8B%D0%BA-%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-42DDF5?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![English](https://img.shields.io/badge/Language-English-A78BFA?style=for-the-badge&labelColor=080D18)](README.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/cs2-autoexec?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/cs2-autoexec/releases/latest)
[![CS2](https://img.shields.io/badge/CS2-Source_2_Sub--Tick-568CFF?style=for-the-badge&labelColor=080D18)](#быстрая-установка)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## Оглавление

1. [Быстрая установка](#быстрая-установка)
2. [Возможности](#возможности)
3. [Архитектура конфига](#архитектура-конфига)
4. [Прицел и HUD](#прицел-и-hud)
5. [Клавиши и бинды](#клавиши-и-бинды)
6. [Настройки звука](#настройки-звука)
7. [Режимы тренировки](#режимы-тренировки)
8. [Бенчмарки](#бенчмарки)
9. [FAQ](#faq)
10. [Telegram-сообщество](#теги-поиска-topics)

---

## Быстрая установка

### Вариант А — Автоустановка в 1 клик (рекомендуется новичкам)
1. Перейдите на страницу **[Releases (v1.5.2)](https://github.com/Vektor010/cs2-autoexec/releases/latest)** и скачайте нужный архив:
   - **`autoexec-ru-v1.5.2.zip`** — русские комментарии и шпаргалка в консоли (`ru/`)
   - **`autoexec-en-v1.5.2.zip`** — английские комментарии и шпаргалка в консоли
2. Распакуйте в любую папку и запустите **[`Install-Autoexec.bat`](Install-Autoexec.bat)**:
   - Автоматически находит папку CS2 `cfg\` через Steam `libraryfolders.vdf` и диски ПК.
   - Сохраняет резервную копию текущих файлов в `_autoexec_backups\<timestamp>\` (есть откат **`[R]`** в 1 клик).
   - Предлагает выбрать язык (**EN / RU**) и либо оставить текущую сенсу из CS2 (`K`), либо пересчитать `832 eDPI` под ваш **DPI мыши** (фирменный прицел `2/2/0` остаётся нетронутым).
   - Проверяет `cs2_video.txt` и при желании включает **Полный экран** (`nowindowborder "0"`) + **Reflex Выкл** (`r_low_latency "0"`).

### Вариант Б — Ручная установка
1. Скопируйте содержимое (`autoexec.cfg`, `knifeMenu.cfg`, папки `autoexec/` и `gamemodes/`) в папку `cfg` игры:

```text
<Диск>\SteamLibrary\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\
```

> [!NOTE]
> Внутри папки `cfg\` должны находиться файл `autoexec.cfg` и папка `autoexec\` рядом с ним (а не `cfg\autoexec\autoexec.cfg`). Основные `.cfg`-файлы в корне репозитория переведены на **английский**, а полная версия с **русскими комментариями и шпаргалкой в консоли** лежит в папке [`ru/`](ru/) — скопируйте её содержимое в `cfg\`, если нужен русский вариант (все бинды и настройки полностью одинаковы).

2. Откройте **Steam** → **Библиотека** → ПКМ по **Counter-Strike 2** → **Свойства** → **Параметры запуска** и укажите:

```text
+exec autoexec -nojoy -full -forcenovsync -novid -noreflex
```

| Параметр | Что делает и какое преимущество даёт |
| :--- | :--- |
| **`+exec autoexec`** | **Активирует этот конфиг при каждом запуске CS2** — автоматически загружает `autoexec.cfg` и все 13 модулей. |
| **`-nojoy`** | Отключает опрос геймпадов и джойстиков, убирая лишнюю фоновую нагрузку на ввод. |
| **`-full`** | Запускает игру в **чистом полном экране** для снижения задержки ввода и более ровного фреймтайма по сравнению с окном без рамки. |
| **`-forcenovsync`** | Принудительно отключает вертикальную синхронизацию (VSync), чтобы не резать FPS и не добавлять инпут-лаг. |
| **`-novid`** | Пропускает стартовую заставку для более быстрого запуска игры. |
| **`-noreflex`** *(опционально)* | Полностью отключает инициализацию **NVIDIA Reflex** на уровне движка (страховка, чтобы игра не включила `LowLatencySleep` после патча; уберите флаг, если хотите тестировать Reflex в меню). |

> [!TIP]
> После запуска CS2 проверьте в меню **Настройки → Изображение → Режим отображения**, что выбран именно **Полный экран** (после обновлений `cs2_video.txt` иногда сбрасывается на «Полноэкранный в окне»).

3. Запустите CS2, откройте консоль клавишей <kbd>~</kbd> (<kbd>Ё</kbd>) и введите `ae` — на экране появится сводка загруженных модулей и горячих клавиш:

<div align="center">
  <img src="assets/cs2_console_preview.ru.svg" width="100%" alt="Превью вывода команды ae в консоли CS2"/>
</div>

---

## Возможности

**Впервые ставите конфиг в CS2?** `Autoexec` — это стартовый набор настроек, который автоматически применяет ваш прицел, звук, сеть, графику и управление при каждом запуске игры. Вам не нужно вручную вбивать десятки консольных команд или заново всё настраивать после обновлений.

В отличие от случайных сборок из старых видео по CS:GO, здесь всё разложено по полочкам специально под **CS2 (Source 2)**:

- **Поставил и играешь (на любой раскладке):** все клавиши привязаны через аппаратный `scancode` — управление работает одинаково на русской и английской раскладке Windows без конфликтов кнопок.
- **Минимальная задержка ввода (`Zero Buffer`):** отключены скрытые паузы движка (`engine_no_focus_sleep 0`, `engine_low_latency_sleep_after_client_tick false`, `cl_net_buffer_ticks 0`, `battery_saver false`, `joystick 0`), выставлен `rate "1000000"`, убрана лишняя нагрузка на CPU (`cl_disable_ragdolls 1`, `cl_autohelp 0`, `demo_flush 0`, `r_drawparticles 0`).
- **Чистый синтаксис CS2 (2026):** удалены все нерабочие команды из CS:GO (`cl_usenewbob`, `snd_mixahead`, устаревшие переменные прицела и `<unbound>`-бинды), консоль очищается при старте через `clear`.
- **Чёткие шаги и ноль лишней музыки (`Crisp EQ`):** пресет `snd_headphone_eq 1`, чистое стерео без виртуальной перспективы, `0%` фоновой музыки, калиброванный 10-секундный таймер бомбы (`12%`) и плавный 21-ступенчатый микшер громкости.
- **13 понятных модулей + 7 режимов тренировки:** каждая группа настроек лежит в отдельном прокомментированном файле (`crosshair.cfg`, `audio.cfg`, `keybinds.cfg` и т.д.) плюс готовые команды тренировок (`prac`, `warmup`, `kz`, `lkz`, `bhop`, `vv`, `uidemo`) и меню ножей `knife` (`sv_cheats 1`).

| Сравнение | CS2 Competitive Autoexec | Обычные сборки из сети |
| :--- | :---: | :---: |
| **Команды CS2 (Source 2)** | ✅ 100% актуальный синтаксис 2026 | ❌ Мусор и ошибки из CS:GO |
| **Раскладка (`RU` / `EN`)** | ✅ Аппаратный `scancode` (без сбоев) | ❌ Ломаются на русской раскладке |
| **Структура** | ✅ 13 модулей с комментариями + 7 режимов | ❌ Свалка в одном файле |
| **Звук и прицел** | ✅ `Crisp EQ` + статика `2/2/0` + фикс AUG/SG | ❌ Дефолт или случайные числа |

---

## Архитектура конфига

Конфиг разделён на **13 независимых модулей** и **7 тренировочных режимов** — никаких свалок в одном файле:

<div align="center">
  <img src="assets/cs2_architecture.ru.svg" width="100%" alt="Архитектура выполнения CS2 Competitive Autoexec"/>
</div>

| Файл / Папка | Назначение |
| :--- | :--- |
| [`autoexec.cfg`](autoexec.cfg) | Точка входа: сбрасывает старые бинды (`unbindall`), задаёт цвета консоли (`log_color`), подключает все 13 модулей и выводит шпаргалку. |
| [`autoexec/aliases.cfg`](autoexec/aliases.cfg) | Команды консоли (`ae`, `prac`, `bhop`, `kz`, `lkz`, `vv`, `uidemo`, `comp`, `hax`, `rg`, `dc`, `q`) и алиасы `+bomb-drop`, `toggleNoclip`, `refundAll`. |
| [`autoexec/audio.cfg`](autoexec/audio.cfg) | `Crisp EQ`, `snd_surround_speakers 0`, отключение музыки, 10-секундный таймер бомбы (`0.0144`), 21-ступенчатый микшер (`=/-`) и мут по `End`. |
| [`autoexec/buybinds.cfg`](autoexec/buybinds.cfg) | Быстрая покупка по слотам Loadout и Numpad без пересечения с боевыми клавишами. |
| [`autoexec/crosshair.cfg`](autoexec/crosshair.cfg) | Статический красный крест `2/2/0` с центральной точкой, тонкие риски AWP и точка в зуме AUG / SG 553. |
| [`autoexec/game.cfg`](autoexec/game.cfg) | `developer 0`, `joystick 0`, отключение авто-съёма глушителя (`cl_silencer_mode 0`), настройки снайперок и наблюдения. |
| [`autoexec/hud.cfg`](autoexec/hud.cfg) | Нецентрированный радар на всю карту (`0.40`), телеметрия просадок, диагностика сети на `[` и `]`. |
| [`autoexec/keybinds.cfg`](autoexec/keybinds.cfg) | Вся соревновательная раскладка через `scancode` (стрелки `scancode79–82` отвязаны во избежание случайного сбития прицела). |
| [`autoexec/mouse_sensitivity.cfg`](autoexec/mouse_sensitivity.cfg) | `sensitivity "1.04"` (`832 eDPI` @ `800 DPI`, `~50.0 см/360°`), `zoom_sensitivity_ratio "1.00"`, `m_yaw 0.022`. |
| [`autoexec/network.cfg`](autoexec/network.cfg) | `rate "1000000"`, `cl_net_buffer_ticks 0`, `cq_buffer_bloat_msecs_max 64`, отключение клиентского прогноза попаданий. |
| [`autoexec/trash_talk.cfg`](autoexec/trash_talk.cfg) | 30 вежливо-ироничных реплик на <kbd>F10</kbd>, не нарушающих правила и Trust Factor. |
| [`autoexec/video.cfg`](autoexec/video.cfg) | `fps_max 0`, `fps_max_ui 240`, `r_fullscreen_gamma 2.06`, `engine_no_focus_sleep 0`, `r_player_visibility_mode 1`. |
| [`autoexec/viewmodel.cfg`](autoexec/viewmodel.cfg) | Оптимальное положение рук (`fov 68`, `x 2.5`, `y 2.0`, `z -2.0`) под Source 2. |
| [`autoexec/printMsg.cfg`](autoexec/printMsg.cfg) | Очищает старый лог и выводит в консоль компактную схему клавиш при старте. |
| [`gamemodes/`](gamemodes) + [`knifeMenu.cfg`](knifeMenu.cfg) | Локальные режимы тренировок (`practice`, `competitive`, `kz`, `vanilla_kz`, `bhop`, `1v1`, `demo_viewer`) и меню ножей (`knife`). |

---

## Прицел и HUD

<div align="center">
  <img src="assets/cs2_crosshair_hud.ru.svg" width="100%" alt="Настройки прицела, HUD и звука Crisp EQ"/>
</div>

```text
crosshair 1; cl_crosshairstyle 4; cl_crosshairdot 1; cl_crosshairsize 2; cl_crosshairthickness 2; cl_crosshairgap 0; cl_crosshair_drawoutline 0; cl_crosshair_t 0; cl_crosshair_recoil 0; cl_crosshairalpha 255; cl_crosshaircolor_r 255; cl_crosshaircolor_g 0; cl_crosshaircolor_b 0; cl_crosshair_sniper_width 1; cl_sniper_show_inaccuracy 0; cl_ironsight_usecrosshaircolor 1; cl_ironsight_dot_scale 1; cl_crosshair_friendly_warning 0
```

| Параметр | Значение | Назначение |
| :--- | :---: | :--- |
| `cl_crosshairstyle` | `4` | Статический крест (не расширяется при беге и стрельбе) |
| `cl_crosshairsize` / `thickness` / `gap` | `2` / `2` / `0` | Компактная геометрия для светлых и тёмных карт |
| `cl_crosshairdot` | `1` | Центральная точка для точных выстрелов на дальней дистанции |
| `cl_crosshair_recoil` | `0` | Прицел остаётся строго в центре экрана без следования за отдачей |
| `cl_sniper_show_inaccuracy` | `0` | Чёткие тонкие риски в зуме AWP / Scout без размытия |
| `cl_ironsight_dot_scale` | `1` | Фиксирует точку прицеливания в коллиматоре AUG / SG 553 |
| `cl_crosshair_friendly_warning` | `0` | Отключает предупреждающий индикатор при наведении на тиммейта |
| `ch_red` / `ch_green` / `ch_cyan` | Алиас консоли | Мгновенное переключение прицелов в консоли: Красный `2/2/0`, Зелёный `2/1/-2`, Бирюзовый `1.5/1/-1` |

---

## Клавиши и бинды

### Боевая раскладка, гранаты и движение

| Клавиша | Команда / Алиас | Действие |
| :--- | :--- | :--- |
| <kbd>Left Shift</kbd> | `+duck` | Присесть (снимает нагрузку с мизинца при длительной игре) |
| <kbd>Left Ctrl</kbd> | `+sprint` | Тихий шаг (Walk) |
| <kbd>Space</kbd> | `+jump` | Прыжок (колёсико `MWHEELUP` / `MWHEELDOWN` переключает оружие) |
| <kbd>C</kbd> | `+bomb-drop` | Мгновенный сброс C4 без доставания в руки |
| <kbd>X</kbd> | `slot12` | Мед-шприц (Healthshot) |
| <kbd>Space</kbd> + <kbd>K</kbd> | `-attack` | Стабильный Jumpthrow по схеме `sh1ro` |
| <kbd>Z</kbd> / <kbd>V</kbd> / <kbd>6</kbd> / <kbd>7</kbd> | `Smoke` / `HE` / `Molly` / `Decoy` | Прямой выбор нужной гранаты (с автопокупкой для `6` и `7`) |
| <kbd>H</kbd> | `switchhands` | Смена ведущей руки (левая / правая) |
| <kbd>MOUSE4</kbd> / <kbd>MOUSE5</kbd> | `Radar Zoom` / `voiceToggle` | Зум радара `0.35 ↔ 0.70` / переключение голосового чата |
| <kbd>Left Alt</kbd> | `+voicerecord` | Голосовой чат (Push-to-Talk) |

### Закупка, звук, телеметрия и сервис

| Клавиша | Команда / Алиас | Действие |
| :--- | :--- | :--- |
| <kbd>J</kbd> / <kbd>U</kbd> | `buyVest` / `buyVestHelm` | Бронежилет / броня + шлем |
| <kbd>;</kbd> <kbd>L</kbd> <kbd>'</kbd> <kbd>I</kbd> <kbd>O</kbd> | `buyRifle0–4` | Быстрая покупка винтовок из Loadout |
| <kbd>P</kbd> <kbd>,</kbd> <kbd>/</kbd> <kbd>.</kbd> | `buyPistol` / `buyMidTier` | Покупка пистолетов, ПП и дробовиков |
| <kbd>F3</kbd> / <kbd>F4</kbd> / <kbd>Backspace</kbd> | `autobuy` / `rebuy` / `refundAll` | Автозакуп / повтор закупа / возврат покупок во фризтайме |
| <kbd>=</kbd> / <kbd>-</kbd> (<kbd>Num +/-</kbd>) | `volumeUp` / `volumeDown` | Тихий 21-ступенчатый микшер громкости (`±5%` по квадратичной шкале) |
| <kbd>End</kbd> / <kbd>Home</kbd> | `mute_toggle` / `clear` | Полный мут с возвратом уровня / очистка консоли |
| <kbd>Delete</kbd> / <kbd>F5</kbd> | `ignorerad` / `clutch_mode_toggle` | Заглушить радио / мут команды в клатче до конца раунда |
| <kbd>F8</kbd> / <kbd>F9</kbd> | `cl_drawhud` / `net_connections_stats` | Скрыть HUD / сводка маршрутов SDR |
| <kbd>[</kbd> / <kbd>]</kbd> | `debug-hud` / `debug-console` | Телеметрия FPS & Loss / сетевая диагностика в консоль |
| <kbd>F10</kbd> / <kbd>N</kbd> | `tt` / `toggleNoclip` | Чат-реплики / полёт `noclip` (`sv_cheats 1`) |

---

## Настройки звука

Модуль [`autoexec/audio.cfg`](autoexec/audio.cfg) настроен на чистое позиционирование шагов и гранат без лишнего фонового шума:

- **Пресет и сцена:** `snd_headphone_eq 1` (**Crisp EQ**), принудительное стерео (`snd_surround_speakers 0`) и отключённая коррекция перспективы (`snd_steamaudio_enable_perspective_correction false`).
- **Микрофон без задержки:** `voice_always_sample_mic 1` исключает срезание первого слога при нажатии Push-to-Talk.
- **Тишина в раунде:** вся музыка меню, MVP, старта и конца раунда выставлена в `0.00`, оставлен только 10-секундный таймер бомбы (`snd_tensecondwarning_volume 0.0144` — `12%` громкости).
- **Квадратичный микшер:** клавиши <kbd>=</kbd> / <kbd>-</kbd> (и <kbd>Numpad +</kbd> / <kbd>-</kbd>) плавно меняют громкость с шагом `5%`, а <kbd>End</kbd> мгновенно отключает и возвращает предыдущий уровень.

---

## Режимы тренировки

Откройте консоль <kbd>~</kbd> (<kbd>Ё</kbd>) на локальном сервере и введите нужный алиас из [`gamemodes/`](gamemodes):

| Команда | Файл | Описание |
| :--- | :--- | :--- |
| `prac` | [`gamemodes/practice.cfg`](gamemodes/practice.cfg) | Сервер для раскидок: бесконечные гранаты, траектории, `sv_cheats 1` |
| `warmup` | [`gamemodes/competitive.cfg`](gamemodes/competitive.cfg) / `fast` | Быстрый рестарт и разминка перед матчами |
| `kz` / `lkz` | [`gamemodes/kz.cfg`](gamemodes/kz.cfg) / [`vanilla_kz.cfg`](gamemodes/vanilla_kz.cfg) | Тренировка прыжков и стрейфов (Kreedz / Vanilla KZ) |
| `bhop` | [`gamemodes/bhop.cfg`](gamemodes/bhop.cfg) | Тренировка распрыжки (Bunnyhop) |
| `vv` | [`gamemodes/1v1.cfg`](gamemodes/1v1.cfg) | Настройка дуэльной карты 1v1 |
| `uidemo` | [`gamemodes/demo_viewer.cfg`](gamemodes/demo_viewer.cfg) | Удобный режим разбора демо-записей |
| `knife` | [`knifeMenu.cfg`](knifeMenu.cfg) | Меню выдачи ножей в тренировке (`sv_cheats 1`) |

---

## Бенчмарки

<details>
<summary><b>Тестовый замер FPS (1920×1440: 1104.5 Avg / 442.3 P1 · рекорд 1% Low), ограничения и стек Windows / BIOS</b></summary>

<br/>

<div align="center">
  <img src="assets/cs2_vprof_1104fps_442p1.png" width="90%" alt="Замер CS2 VProf: 1104.5 Avg FPS и 442.3 P1"/>
</div>

<br/>

Замер выполнен на **Windows 11 Pro 26H2 (Build 26300) · RTX 5080 + Ryzen 7 9850X3D · 64 GB DDR5 6000 MHz** (карта `fpsheaven` / `BY ANGEL`, 120 секунд, 132 162 кадра):

| Этап настройки | Средний FPS (`Avg`) | 1% Low (`P1`) | `FrameTotal` (`Avg / P99`) |
| :--- | :---: | :---: | :---: |
| До оптимизации (Окно без рамки + Reflex Boost) | `1018.3` | `394.2` | `0.98 / 2.54 мс` |
| Полный экран + Reflex Выкл + движок CS2 | `1096.0` | `389.5` | `0.91 / 2.57 мс` |
| Профиль NVIDIA + анизотропка от игры (`FCLK 2000`, `tRP 36`) | `1122.2` | `425.0` | `0.89 / 2.35 мс` |
| **Финал: новые тайминги ОЗУ (`FCLK 2100`, `tRP 28`, `Nitro 1/2/0`)** | **`1104.5`** | **`442.3`** | **`0.91 / 2.26 мс`** |

### Что не рекомендуется включать при высоком FPS
1. **NVIDIA Reflex (`r_low_latency 2`):** при 1000+ FPS добавляет `LowLatencySleep` (до `0.60 мс` на кадр) — держите `r_low_latency 0`.
2. **`engine_low_latency_sleep_after_client_tick true`:** оставляйте `false`.
3. **Полноэкранный в окне (`nowindowborder 1`):** используйте чистый полный экран (`nowindowborder 0`) для меньшей задержки ввода и более ровного кадра.
4. **Принудительные `16x AF` и `Quality` в драйвере:** ставьте `High performance (20)` + `Управление от приложения (0)`.
5. **VSync и глобальный G-SYNC:** отключить (`Force Off`, `fps_max 0`).

### Сопутствующий стек Vektor010 (Windows, GPU и BIOS)
- **[Win11 Gaming & Latency Optimizer](https://github.com/Vektor010/windows-11-gaming-optimizer)** — MSI-прерывания PCIe/GPU, `MMCSS Games`, отключение энергосбережения USB/NVMe, очистка служб и `NV-Global-Gaming.nip`.
- **BIOS / ОЗУ / CPU:** MSI MPG X870E EDGE TI WIFI (`1.A93`, AGESA `1.3.0.1d`), Ryzen 7 9850X3D, 64 GB (`2×32 ГБ`) ADATA DDR5 `6000 MT/s` 1:1 (`MCLK=UCLK=3000`, `FCLK=2100–2167`), `CL28-36-28-40-76 1T`, `Nitro 1/2/0`.

<div align="center">
  <img src="assets/bios_ram_pbo_timings.png" width="90%" alt="Тайминги ОЗУ и настройки PBO (ZenTimings + Ryzen SDT)"/>
</div>

<details>
<summary><b>⚙️ Полные настройки BIOS, напряжения, тайминги DDR5 и тесты стабильности (9850X3D · 64 GB DR)</b></summary>

<br/>

| Раздел | Параметры |
| :--- | :--- |
| **Платформа и ОЗУ** | AMD Ryzen 7 9850X3D · MSI MPG X870E EDGE TI WIFI (`1.A93`) · `2×32 ГБ` Hynix Dual Rank (`6000 MT/s` 1:1, активный обдув P12) |
| **Частоты и опции** | `MCLK=UCLK=3000 MHz` · `FCLK=2100` (`2167` в тесте) · `GDM=Disabled` · `Power Down=Disabled` · `Nitro=1/2/0` · `BankSwapMode=Swap APU` · `Spread Spectrum=Disabled` · `Curve Optimizer=Disabled` (стабильность FCLK) |
| **Напряжения** | `VSOC 1.185V` · `MEM VDD 1.400V` · `MEM VDDQ 1.300V` · `CPU VDDIO 1.300V` · `CLDO VDDP 0.90–0.95V` · `VDDG=Auto` · `ODT/RTT=Auto` |
| **Основные тайминги** | `tCL 28` · `tRCDWR 16` · `tRCDRD 36` · `tRP 28` · `tRAS 40` · `tRC 76` · `tWR 48` · `tRFC1 384` · `tREFI 65535` |
| **Вторичные и Turn Around** | `tRTP 12` · `tRRDL 12` · `tRRDS 8` · `tFAW 32` · `tWTRL 14` · `tWTRS 3` · `tRDRDSCL 5` · `tWRWRSCL 6` · `tRDRDSC/tWRWRSC 1/1` · `tRDRDSD/DD 8/8` · `tWRWRSD/DD 8/8` · `tWRRD 7` · `tRDWR 16` |
| **Тесты стабильности** | **Linpack Xtreme** (`FCLK 2167`, `Nitro 1/2/0`, план без парковки ядер): `636.82 Avg / 638.31 Max GFlops` (`PASSED`) · **TM5** (`DDR5 Ryzen3D`, 4+ цикла): `0` ошибок · **AIDA64** (`FCLK 2000`): `63927 / 89154 / 63202 МБ/с`, `67.2 нс` |

</details>

</details>

---

## FAQ

- **Слетит ли мой текущий конфиг или привязки клавиш?**  
  Перед загрузкой вызывается `unbindall`, чтобы исключить конфликты со старыми биндами из CS:GO. Если хотите сохранить свои настройки, сделайте копию вашей папки `cfg` перед распаковкой.
- **Работает ли раскладка, если в Windows включён русский язык?**  
  Да. Все бинды в [`autoexec/keybinds.cfg`](autoexec/keybinds.cfg) привязаны через аппаратные `scancode`, поэтому клавиши срабатывают одинаково на любой раскладке.
- **Как поменять чувствительность мыши или прицел под себя?**  
  Откройте [`autoexec/mouse_sensitivity.cfg`](autoexec/mouse_sensitivity.cfg) или [`autoexec/crosshair.cfg`](autoexec/crosshair.cfg) в любом текстовом редакторе, поменяйте значения и введите `ae` в консоли CS2.
- **Безопасно ли использовать этот конфиг в Premier и на Faceit?**  
  Да. Конфиг использует только стандартные команды движка Source 2 без сторонних программ и вмешательства в память игры. Команды тренировок (`knife`, `toggleNoclip`) работают только при `sv_cheats 1` на локальном сервере.

---

## Теги поиска (Topics)

`cs2-autoexec` · `cs2-config` · `counter-strike-2` · `cs2-cfg-2026` · `subtick-config` · `zero-input-lag` · `crisp-eq` · `crosshair` · `faceit` · `premier` · `jumpthrow` · `keybinds` · `source-2` · `nexcorepc` · `vektor010`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ Если проект оказался полезен — поставь [Star](https://github.com/Vektor010/cs2-autoexec/stargazers) репозиторию и заходи в наш [Telegram](https://t.me/nexcorepc/)!**  
Проект распространяется под **[лицензией MIT](LICENSE)**.

</div>
