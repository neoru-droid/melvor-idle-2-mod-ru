using System.Collections.Generic;

namespace Melvor2MasterChest.Core;

public static class Strings
{
    private static readonly Dictionary<string, (string Ru, string En)> Map = new()
    {
        ["title"] = ("Рунная Шкатулка Мастера", "Runic Master's Chest"),
        ["tab_combat"] = ("Бой и колбы", "Combat & Flasks"),
        ["tab_time"] = ("Машина времени", "Time Machine"),
        ["tab_skills"] = ("25 навыков", "25 Skills"),
        ["tab_codex"] = ("Спавнер 1 810", "Spawner 1,810"),
        ["tab_save"] = ("Сейв и Cloud", "Save & Cloud"),

        ["ribbon_alchemy"] = ("Алхимия боя и времени", "Combat & Time Alchemy"),
        ["ribbon_skills_codex"] = ("Студия 25 навыков и Кодекс дропа", "25 Skills Studio & Drop Codex"),
        ["ribbon_chronometer"] = ("Хронометр Машины времени", "Time Machine Chronometer"),
        ["ribbon_offline"] = ("Офлайн-прыжок и сутки", "Offline Jump & Day Cycle"),
        ["ribbon_skills_all"] = ("Студия всех 25 навыков и Гильдии мастерства", "All 25 Skills & Mastery Guilds"),
        ["ribbon_codex_full"] = ("Кодекс дропа и спавнер предметов", "Drop Codex & Item Spawner"),
        ["ribbon_save_guard"] = ("Защита сейвов и Melvor Cloud", "Save Safety & Melvor Cloud"),

        ["flask_god"] = ("Бессмертие", "God Mode"),
        ["flask_xp"] = ("Опыт XP", "XP Mult"),
        ["flask_speed"] = ("Скорость", "Tick Speed"),
        ["flask_on"] = ("100% HP", "100% HP"),
        ["flask_off"] = ("Выкл", "Off"),

        ["sec_offline"] = ("ПРЫЖОК ОФЛАЙН-ПРОГРЕССА (через OfflineProgress):", "OFFLINE PROGRESS JUMP (native OfflineProgress):"),
        ["sec_runes"] = ("РУНИЧЕСКИЕ МОДИФИКАТОРЫ:", "RUNIC MODIFIERS:"),
        ["sec_currencies"] = ("ВАЛЮТЫ И СЛОТЫ БАНКА:", "CURRENCIES & BANK SLOTS:"),
        ["sec_tod"] = ("Время суток:", "Time of day:"),

        ["mod_oneshot"] = ("Ваншот врагов (защита боссов)", "One-Hit Kill (boss guard)"),
        ["mod_autoloot"] = ("Удвоение дропа и 0 штрафа смерти", "Double Loot & No Death Penalty"),
        ["mod_preserve"] = ("Сохранять еду, руны, стрелы и молитвы", "Preserve Food, Runes, Ammo & Prayer"),
        ["mod_tod"] = ("Смена суток: Утро / День / Закат / Ночь", "Time of Day: Morning / Day / Sunset / Night"),
        ["mod_boss_guard"] = ("Защита квестовых врагов и боссов от ваншота", "Protect quest & boss enemies from One-Hit"),

        ["btn_gp"] = ("+1M GP", "+1M GP"),
        ["btn_slayer"] = ("+50K Истр.", "+50K Slayer"),
        ["btn_prayer"] = ("+50K Молитв", "+50K Prayer"),
        ["btn_slots"] = ("+50 слотов", "+50 Slots"),

        ["tod_auto"] = ("Авто", "Auto"),
        ["tod_morning"] = ("Утро", "Morning"),
        ["tod_day"] = ("День", "Day"),
        ["tod_sunset"] = ("Закат", "Sunset"),
        ["tod_night"] = ("Ночь", "Night"),

        ["jump_1h"] = ("+1 ч", "+1h"),
        ["jump_4h"] = ("+4 ч", "+4h"),
        ["jump_12h"] = ("+12 ч", "+12h"),
        ["jump_24h"] = ("+24 ч", "+24h"),

        ["preset_qol"] = ("Только QoL", "QoL Only"),
        ["preset_ares"] = ("Бог Ареса", "God of Ares"),
        ["preset_reset"] = ("Сброс Alt+0", "Reset Alt+0"),

        ["skill_lvl_fmt"] = ("Ур. {0} / {1}", "Lv. {0} / {1}"),
        ["skill_add1"] = ("+1 ур.", "+1 Lv"),
        ["skill_add10"] = ("+10 ур.", "+10 Lv"),
        ["skill_max"] = ("Ур. 99", "Lv. 99"),
        ["skill_all99"] = ("Все навыки 99", "All Skills 99"),
        ["mastery_boost"] = ("+500 очков Гильдии", "+500 Guild Pts"),
        ["mastery_label"] = ("Гильдия мастерства: {0} ({1} / {2})", "Mastery Guild: {0} ({1} / {2})"),
        ["mastery_none"] = ("Гильдия мастерства недоступна для этого навыка", "No Mastery Guild for this skill"),

        ["codex_search_ph"] = ("Поиск RU / EN: бревно, голбин, шлем, руна...", "Search RU / EN: log, golbin, helm, rune..."),
        ["cat_all"] = ("Все", "All"),
        ["cat_equip"] = ("Снаряжение", "Gear"),
        ["cat_food"] = ("Еда", "Food"),
        ["cat_res"] = ("Ресурсы", "Resources"),
        ["cat_magic"] = ("Руны", "Runes"),
        ["cat_other"] = ("Прочее", "Other"),
        ["codex_qol_hint"] = ("Режим «Только QoL»: кнопки выдачи скрыты, работает как справочник дропа.", "QoL Only mode: spawn buttons hidden, acting as a Drop Codex."),
        ["codex_in_bank"] = ("В банке: {0}", "In bank: {0}"),
        ["codex_source_none"] = ("Источник: ремесло / магазин / редкий дроп", "Source: crafting / shop / rare drop"),
        ["spawn_custom"] = ("Своё:", "Custom:"),

        ["save_backup_now"] = ("Сделать бэкап SaveString сейчас", "Create SaveString Backup Now"),
        ["save_copy_str"] = ("Копировать SaveString в буфер", "Copy SaveString to Clipboard"),
        ["save_cloud_warn"] = ("Внимание: открыт облачный слот Melvor Cloud. Локальный бэкап сохраняется до правок.", "Notice: Melvor Cloud slot is active. Local backup is saved before edits."),
        ["save_local_ok"] = ("Активен локальный слот. Автобэкап SaveString перед правками включён.", "Local save slot active. Automatic SaveString backup before edits is ready."),
        ["save_backup_ready"] = ("Бэкап SaveString готов", "SaveString Backup Ready"),
        ["save_backup_wait"] = ("Бэкап создастся до правок", "Backup Runs Before Edits"),
        ["opt_persist"] = ("Запоминать язык, масштаб и QoL-режим", "Remember language, scale and QoL mode"),
        ["opt_minihud"] = ("Показывать компактный мини-HUD в бою", "Show compact mini-HUD in combat"),
        ["about_line"] = ("Рунная Шкатулка Мастера v1.0 | Горячие клавиши: F1, Alt+1..8, Alt+0, L3+R3 | ESC закрывает окно", "Runic Master's Chest v1.0 | Hotkeys: F1, Alt+1..8, Alt+0, L3+R3 | ESC closes overlay"),
        ["patch_disabled"] = ("Отключено после патча (фикс в Telegram @neoru_droid)", "Disabled after patch (check Telegram @neoru_droid)"),

        ["hud_prefix"] = ("Шкатулка", "Chest"),
        ["hud_god"] = ("Бессм.", "God"),
        ["hud_ohk"] = ("Ваншот", "1-Hit"),
        ["hud_qol"] = ("QoL", "QoL"),
        ["waiting_save"] = ("Загрузите персонажа, чтобы активировать шкатулку", "Load a character save to activate the chest"),

        ["toast_reset"] = ("Alt+0: все эффекты шкатулки сброшены", "Alt+0: all chest effects reset"),
        ["toast_backup"] = ("Локальный бэкап SaveString сохранён", "Local SaveString backup saved"),
        ["toast_copied"] = ("SaveString скопирован в буфер обмена", "SaveString copied to clipboard"),
        ["toast_offline"] = ("Запущен офлайн-прыжок +{0} ч", "Offline jump +{0}h started"),
        ["toast_spawn"] = ("Выдано в банк: {0} x{1}", "Added to bank: {0} x{1}"),
        ["toast_currency"] = ("Начислено: {0}", "Granted: {0}"),
        ["toast_preset_qol"] = ("Пресет «Только QoL» включён", "QoL Only preset enabled"),
        ["toast_preset_ares"] = ("Пресет «Бог Ареса» включён", "God of Ares preset enabled"),
        ["toast_skill_up"] = ("{0}: уровень {1}", "{0}: level {1}"),
        ["toast_mastery_up"] = ("Гильдия мастерства +{0} очков", "Mastery Guild +{0} pts")
    };

    public static IReadOnlyCollection<string> AllKeys => Map.Keys;

    public static string Get(string key, UiLanguage lang)
    {
        if (!Map.TryGetValue(key, out (string Ru, string En) pair))
        {
            return key;
        }
        return lang == UiLanguage.En ? pair.En : pair.Ru;
    }

    public static string Format(string key, UiLanguage lang, params object[] args)
    {
        return string.Format(Get(key, lang), args);
    }
}
