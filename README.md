<!-- NEORU_EN_START -->
[Русский ↓](#user-content-ru) · [English Showcase](https://neoru-droid.github.io/en/games/melvor-idle-2/)

# Melvor Idle 2 - Runic Master's Chest Mod Menu v1.0 [EN / RU]

In-game **Runic Master's Chest** overlay (`v1.0`, built-in `EN / RU` switcher), bilingual Cheat Engine table (`.CT`), and 2-profile Save Pack for **Melvor Idle 2: A RuneScape Adventure** (`v0.11.7-alpha`, Steam build `27079290`). Runs directly as a native Godot 4 `CanvasLayer` without Melvor Mod Loader, works on Windows and Steam Deck (`1280x800` `80%` scale + `L3 + R3` gamepad toggle), and stays compatible with the standalone Russian localization.

![Runic Master's Chest v1.0 for Melvor Idle 2](docs/screenshots/cover_mod_menu.png)

## Download

- **[Mod Menu v1.0 (ZIP, 77 KB)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2-ModMenu-v1.0.zip)** · [VirusTotal (0 / 65)](https://www.virustotal.com/gui/file/4d4a1f8311cee5462bc1e6ce3f856b8127963f6235a95a27466a7baa884d82bd)
- **[Cheat Engine Table EN v1.0 (.CT)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2_EN_v1.0.CT)** · [VirusTotal (0 / 61)](https://www.virustotal.com/gui/file/686227bf59bfd52f9465a1affdc321b79471cacb5a14b8683f675329cc2437d2)
- **[Cheat Engine Table RU v1.0 (.CT)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2_RU_v1.0.CT)** · [VirusTotal (0 / 61)](https://www.virustotal.com/gui/file/0e9e93d97fda139df3e49797e0b04a16fd4e2508f74f11abd64266fb48c38a8d)
- **[2-Profile Save Pack v1.0 (ZIP, 105 KB)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2-SavePack-v1.0.zip)** · [VirusTotal (0 / 56)](https://www.virustotal.com/gui/file/e445e7c6f0db1efd19f5d4989713739e365bcc481e3de1c4f91ce6dd1dafc2ca)

## Features

- **Combat & Currencies**: God Mode (enemy AI stays active), One-Hit Kill with boss and quest guard, Double Loot and No Death Penalty, preserve food, runes, ammo and prayer points, direct GP / Slayer Coins / Prayer Points grants, and Bank slot expansion, paired with 3 animated alchemical status flasks.
- **Time Machine**: `1x-20x` tick speed via native `PropagateTick`, native `+1h / +4h / +12h / +24h` `OfflineProgress` jumps, and live Time of Day switcher (`Morning / Day / Sunset / Night`) on an animated brass chronometer dial with clean `Alt+0` rollback.
- **25 Skills Studio & Mastery Guilds**: `+1 / +10 / 99` level controls for all 25 skills, XP multiplier, Mastery Guild points boost, and 1-click presets (`Codex Only`, `God of Ares`, `Reset Alt+0`).
- **Drop Codex & Visual Spawner (1,810 items)**: native game icons, bilingual EN/RU search, real drop sources from `DropTables`, and bank spawner (`Codex Only` hides spawn buttons for pure reference browsing).
- **Save Safety & Controls**: automatic offline `SaveString` backup before edits, `Melvor Cloud` slot notice, `F1 / F2` toggle, `ESC` closes overlay without pausing, `Alt+1..8` hotkeys, `Alt+0` instant reset, `80% / 100% / 125%` UI scale, and `L3 + R3` gamepad support.

## Install

1. **Windows**: close the game, extract `MelvorIdle2-ModMenu-v1.0.zip`, and place `winmm.dll` and `Melvor2MasterChest.dll` in the game folder next to `Melvor2.exe`. Press `F1` (or `F2`) in-game; switch `EN / RU` in the top bar.
2. **Steam Deck / Linux (Proton)**: extract the archive, run `sh ./install-steamdeck.sh`, and add to Steam Launch Options:
   ```text
   WINEDLLOVERRIDES="winmm=n,b" %command%
   ```
3. **Uninstall**: delete `winmm.dll` and `Melvor2MasterChest.dll` from the game folder.
4. **Cheat Engine .CT**: open `MelvorIdle2_EN_v1.0.CT` in Cheat Engine `7.5+`, attach to `Melvor2.exe`, activate `[Enable Table]` first, then toggle desired scripts one by one.
5. **Save Pack**: includes `01_Rich_Start` (Act 1 untouched, `5,000,000 GP`, `25,000` Slayer Coins & Prayer Points) and `02_Sandbox_Master` (all 25 skills Lv 99, `250,000,000 GP`, stocked bank), each with both `SaveString.txt` and a ready `.sav` file.

## Links

- [English Showcase (video demo & screenshots)](https://neoru-droid.github.io/en/games/melvor-idle-2/)
- [All games catalog](https://neoru-droid.github.io/en/)
<!-- NEORU_EN_END -->

---

<a id="user-content-ru"></a>

# Melvor Idle 2 - Мод-меню «Рунная Шкатулка Мастера» v1.0 [EN / RU]

[Страница игры и видео-демо](https://neoru-droid.github.io/games/melvor-idle-2/) · [Все проекты](https://neoru-droid.github.io/)

Внутриигровая **«Рунная Шкатулка Мастера»** (`v1.0`, встроенный переключатель языка `EN / RU`), двуязычная таблица Cheat Engine (`.CT`) и набор из 2 сохранений для **Melvor Idle 2: A RuneScape Adventure** (`v0.11.7-alpha`, сборка Steam `27079290`). Работает без стороннего мод-лоадера, поддерживает Windows и Steam Deck (`1280x800` масштаб `80%`, вызов `L3 + R3`) и полностью совместимо с моим [русификатором](https://github.com/neoru-droid/melvor-idle-2-ru).

## Скачать

- **[Мод-меню v1.0 (ZIP, 77 КБ)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2-ModMenu-v1.0.zip)** · [VirusTotal (0 / 65)](https://www.virustotal.com/gui/file/4d4a1f8311cee5462bc1e6ce3f856b8127963f6235a95a27466a7baa884d82bd)
- **[Таблица Cheat Engine RU v1.0 (.CT)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2_RU_v1.0.CT)** · [VirusTotal (0 / 61)](https://www.virustotal.com/gui/file/0e9e93d97fda139df3e49797e0b04a16fd4e2508f74f11abd64266fb48c38a8d)
- **[Таблица Cheat Engine EN v1.0 (.CT)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2_EN_v1.0.CT)** · [VirusTotal (0 / 61)](https://www.virustotal.com/gui/file/686227bf59bfd52f9465a1affdc321b79471cacb5a14b8683f675329cc2437d2)
- **[Набор сохранений v1.0 (2 профиля, ZIP, 105 КБ)](https://github.com/neoru-droid/melvor-idle-2-mod-ru/releases/latest/download/MelvorIdle2-SavePack-v1.0.zip)** · [VirusTotal (0 / 56)](https://www.virustotal.com/gui/file/e445e7c6f0db1efd19f5d4989713739e365bcc481e3de1c4f91ce6dd1dafc2ca)

## Возможности

- **Бой и валюты**: бессмертие (враги продолжают атаковать, урон гасится), ваншот с защитой боссов и квестов, удвоение добычи и отключение штрафа смерти, сохранение еды, рун, стрел и очков молитвы, выдача GP / Slayer Coins / Prayer Points, расширение слотов банка и 3 живых алхимических колбы статуса.
- **Машина времени**: ускорение тиков `1x-20x` через родной `PropagateTick`, честный офлайн-прыжок `+1ч / +4ч / +12ч / +24ч` через `OfflineProgress` и смена времени суток (`Утро / День / Закат / Ночь`) на анимированном латунном хронометре с полным откатом по `Alt+0`.
- **Студия 25 навыков и Гильдии мастерства**: прокачка `+1 / +10 / 99` по всем 25 навыкам, множитель XP, очки Гильдий мастерства и пресеты в 1 клик (справочный режим, «Бог Ареса», «Сброс Alt+0»).
- **Кодекс дропа и спавнер 1 810 предметов**: родные иконки игры, поиск на русском и английском (`ё = е`), реальные источники дропа из `DropTables` и выдача в банк (в справочном режиме кнопки выдачи скрыты).
- **Защита сейвов и управление**: автоматический офлайн-бэкап `SaveString` перед правками, предупреждение при слоте `Melvor Cloud`, `F1 / F2` для открытия шкатулки, `ESC` закрывает окно без паузы, `Alt+1..8`, `Alt+0` сброс, масштабы `80% / 100% / 125%` и геймпад `L3 + R3`.

## Скриншоты из игры

| Бой и валюты (RU) | Машина времени и хронометр |
| :---: | :---: |
| ![Рунная Шкатулка Мастера - Бой и валюты](docs/screenshots/modmenu_ru_combat.png) | ![Машина времени - ускорение тиков, офлайн-прыжок и Закат](docs/screenshots/modmenu_ru_time.png) |

| Студия 25 навыков и Гильдии | Кодекс дропа и спавнер 1 810 предметов |
| :---: | :---: |
| ![Студия 25 навыков и Гильдии мастерства](docs/screenshots/modmenu_ru_skills.png) | ![Кодекс дропа и спавнер предметов с родными иконками](docs/screenshots/modmenu_ru_codex.png) |

| Steam Deck (1280x800, 80%) | Таблица Cheat Engine (.CT) |
| :---: | :---: |
| ![Шкатулка на Steam Deck 1280x800 при масштабе 80%](docs/screenshots/modmenu_deck_1280x800.png) | ![Таблица Cheat Engine для Melvor Idle 2](docs/screenshots/ct_ru_showcase.png) |

## Установка

### Windows

1. Закрой игру.
2. Распакуй `MelvorIdle2-ModMenu-v1.0.zip` и скопируй `winmm.dll` и `Melvor2MasterChest.dll` в папку игры рядом с `Melvor2.exe`.
3. В игре нажми `F1` (или `F2`), `ESC` закрывает окно, `Alt+0` сбрасывает все режимы.

### Steam Deck / Linux (Proton)

1. Распакуй архив и выполни `sh ./install-steamdeck.sh`.
2. Добавь в параметры запуска Melvor Idle 2 в Steam:
   ```text
   WINEDLLOVERRIDES="winmm=n,b" %command%
   ```
3. На геймпаде окно открывается нажатием `L3 + R3`.

### Таблица .CT и набор сохранений

- **Таблица Cheat Engine**: открой `MelvorIdle2_RU_v1.0.CT` в Cheat Engine `7.5+`, выбери процесс `Melvor2.exe`, сначала включи `[Активировать таблицу]`, затем включай нужные функции по одной.
- **Набор сохранений**: `01_Rich_Start` (начало Акта 1, `5 000 000 GP`, `25 000` Slayer Coins и Prayer Points) и `02_Sandbox_Master` (все 25 навыков 99 уровня, `250 000 000 GP`, полный банк). В каждой папке лежат `SaveString.txt` и готовый `.sav` файл.

### Удаление

Удали `winmm.dll` и `Melvor2MasterChest.dll` из папки с игрой.

## Проверка VirusTotal

| Файл | Результат | Отчёт |
| :--- | :---: | :--- |
| `MelvorIdle2-ModMenu-v1.0.zip` (`winmm.dll` 0/64, `Melvor2MasterChest.dll` 0/69) | 0 / 65 | [Открыть](https://www.virustotal.com/gui/file/4d4a1f8311cee5462bc1e6ce3f856b8127963f6235a95a27466a7baa884d82bd) |
| `MelvorIdle2_RU_v1.0.CT` | 0 / 61 | [Открыть](https://www.virustotal.com/gui/file/0e9e93d97fda139df3e49797e0b04a16fd4e2508f74f11abd64266fb48c38a8d) |
| `MelvorIdle2_EN_v1.0.CT` | 0 / 61 | [Открыть](https://www.virustotal.com/gui/file/686227bf59bfd52f9465a1affdc321b79471cacb5a14b8683f675329cc2437d2) |
| `MelvorIdle2-SavePack-v1.0.zip` | 0 / 56 | [Открыть](https://www.virustotal.com/gui/file/e445e7c6f0db1efd19f5d4989713739e365bcc481e3de1c4f91ce6dd1dafc2ca) |

Поддержать выход новых модов и переводов добровольно можно на [Boosty](https://boosty.to/cd_tixo), свежие релизы и фиксы выходят в [Telegram @neoru_droid](https://t.me/neoru_droid).
