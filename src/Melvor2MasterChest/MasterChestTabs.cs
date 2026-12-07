using System;
using System.Collections.Generic;
using System.Linq;
using Godot;
using Melvor2MasterChest.Core;

namespace Melvor2MasterChest;

internal interface IChestActions
{
    ModState State { get; }
    MelvorGameBridge Bridge { get; }
    TrainerSafeGuard SafeGuard { get; }
    Font UiFont { get; }
    double AnimTime { get; }
    string SelectedSkillId { get; set; }
    string SearchQuery { get; set; }
    CodexCategory SelectedCategory { get; set; }
    int CustomSpawnQty { get; set; }

    void ToggleGodMode();
    void ToggleOneHit();
    void ToggleBossGuard();
    void ToggleAutoLoot();
    void TogglePreserve();
    void CycleXp();
    void CycleSpeed();
    void SetSpeed(int speed);
    void CycleTimeOfDay();
    void SetTimeOfDay(TimeOfDayPreset preset);
    void JumpOffline(double hours);
    void GrantCurrency(string localId, long amount, string label);
    void AddBankSlots(int delta);
    void BoostSkill(string skillId, int deltaLevels, bool toMax);
    void MaxAllSkills();
    void BoostMastery(string skillId, int points);
    void SpawnCodexItem(string itemId, int qty);
    void CreateBackupNow();
    void CopyBackupString();
    void TogglePersistPrefs();
    void ToggleMiniHud();
    void ToggleLanguage();
    void CycleScale();
    void RebuildCurrentTab();
    void RegisterAnimatedControl(Control ctrl);
}

internal static class MasterChestTabs
{
    public static Control BuildTabContent(ChestTab tab, IChestActions host)
    {
        return tab switch
        {
            ChestTab.CombatFlasks => BuildCombatOverviewTab(host),
            ChestTab.TimeMachine => BuildTimeMachineTab(host),
            ChestTab.Skills25 => BuildSkills25Tab(host),
            ChestTab.CodexSpawner => BuildCodexTab(host),
            ChestTab.SaveCloud => BuildSaveCloudTab(host),
            _ => BuildCombatOverviewTab(host)
        };
    }

    private static Control BuildCombatOverviewTab(IChestActions host)
    {
        var split = new HBoxContainer();
        split.AddThemeConstantOverride("separation", 14);
        split.SizeFlagsVertical = Control.SizeFlags.ExpandFill;
        split.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;

        // LEFT CHAMBER: Alchemical Flasks + Offline Ingots + Runic Switches + Currency Ingots
        PanelContainer leftChamber = MakeChamber(442f);
        var leftVbox = new VBoxContainer();
        leftVbox.AddThemeConstantOverride("separation", 8);
        leftChamber.AddChild(leftVbox);

        leftVbox.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_alchemy", host.State.Language),
            host.UiFont, 13, new Vector2(280f, 30f))));

        // 3 Alchemical Liquid Flasks
        var flaskRow = new HBoxContainer();
        flaskRow.Alignment = BoxContainer.AlignmentMode.Center;
        flaskRow.AddThemeConstantOverride("separation", 14);
        Control godFlask = ChestWidgets.CreateAlchemicalFlask(
            () => host.State.GodMode ? 0.92f : 0.14f,
            () => host.State.GodMode ? ChestTheme.FlaskRuby : ChestTheme.FlaskEmpty,
            () => host.State.GodMode ? Strings.Get("flask_on", host.State.Language) : Strings.Get("flask_off", host.State.Language),
            () => Strings.Get("flask_god", host.State.Language),
            () => host.AnimTime,
            host.UiFont,
            host.ToggleGodMode);
        Control xpFlask = ChestWidgets.CreateAlchemicalFlask(
            () => host.State.XpMultiplier switch { <= 1 => 0.14f, 2 => 0.34f, 5 => 0.56f, 10 => 0.74f, 25 => 0.86f, _ => 0.95f },
            () => host.State.XpMultiplier > 1 ? ChestTheme.FlaskAmber : ChestTheme.FlaskEmpty,
            () => $"x{host.State.XpMultiplier}",
            () => Strings.Get("flask_xp", host.State.Language),
            () => host.AnimTime,
            host.UiFont,
            host.CycleXp);
        Control spdFlask = ChestWidgets.CreateAlchemicalFlask(
            () => host.State.TickSpeedMultiplier switch { <= 1 => 0.14f, 2 => 0.32f, 3 => 0.48f, 5 => 0.64f, 10 => 0.80f, _ => 0.95f },
            () => host.State.TickSpeedMultiplier > 1 ? ChestTheme.FlaskTeal : ChestTheme.FlaskEmpty,
            () => $"{host.State.TickSpeedMultiplier}x",
            () => Strings.Get("flask_speed", host.State.Language),
            () => host.AnimTime,
            host.UiFont,
            host.CycleSpeed);
        host.RegisterAnimatedControl(godFlask);
        host.RegisterAnimatedControl(xpFlask);
        host.RegisterAnimatedControl(spdFlask);
        flaskRow.AddChild(godFlask);
        flaskRow.AddChild(xpFlask);
        flaskRow.AddChild(spdFlask);
        leftVbox.AddChild(flaskRow);

        // Offline Progress Jump Ingots
        leftVbox.AddChild(MakeSectionLabel(Strings.Get("sec_offline", host.State.Language), ChestTheme.InkGold));
        var jumpRow = new HBoxContainer();
        jumpRow.AddThemeConstantOverride("separation", 8);
        foreach (var (key, hrs) in new[] { ("jump_1h", 1.0), ("jump_4h", 4.0), ("jump_12h", 12.0), ("jump_24h", 24.0) })
        {
            var b = new Button { Text = Strings.Get(key, host.State.Language), SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
            ChestTheme.StyleButton(b, ChestTheme.BrassIngot, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 15, 8, 6, 7);
            double hVal = hrs;
            b.Pressed += () => host.JumpOffline(hVal);
            jumpRow.AddChild(b);
        }
        leftVbox.AddChild(jumpRow);

        // Runic Switches
        leftVbox.AddChild(MakeSectionLabel(Strings.Get("sec_runes", host.State.Language), ChestTheme.BorderEmerald));
        leftVbox.AddChild(MakeRuneToggleRow(Strings.Get("mod_oneshot", host.State.Language), "Alt+2", host.State.OneHitKill, host.ToggleOneHit));
        leftVbox.AddChild(MakeRuneToggleRow(Strings.Get("mod_autoloot", host.State.Language), "Alt+3", host.State.AutoLootNoDeathPenalty, host.ToggleAutoLoot));
        leftVbox.AddChild(MakeRuneToggleRow(Strings.Get("mod_preserve", host.State.Language), "Alt+4", host.State.PreserveConsumables, host.TogglePreserve));
        string todBadge = FormatTimeOfDay(host.State.TimeOfDay, host.State.Language);
        leftVbox.AddChild(MakeRuneToggleRow($"{Strings.Get("sec_tod", host.State.Language)} {todBadge}", "Alt+5", host.State.TimeOfDay != TimeOfDayPreset.Auto, host.CycleTimeOfDay));

        // Quick Currency & Bank Slots Strip
        var curRow = new HBoxContainer();
        curRow.AddThemeConstantOverride("separation", 8);
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_gp", host.State.Language), () => host.GrantCurrency("GoldPieces", 1_000_000, "+1M GP")));
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_slayer", host.State.Language), () => host.GrantCurrency("SlayerCoins", 50_000, "+50K Slayer")));
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_slots", host.State.Language), () => host.AddBankSlots(50)));
        leftVbox.AddChild(curRow);

        split.AddChild(leftChamber);

        // RIGHT CHAMBER: Quick 12 Skills Grid + Selected Skill Mastery Bar + Quick Codex Spawner
        PanelContainer rightChamber = MakeChamber(0f);
        rightChamber.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        var rightVbox = new VBoxContainer();
        rightVbox.AddThemeConstantOverride("separation", 8);
        rightChamber.AddChild(rightVbox);

        rightVbox.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_skills_codex", host.State.Language),
            host.UiFont, 13, new Vector2(340f, 30f))));

        List<SkillSnapshot> skills = host.Bridge.GetSkillSnapshots();
        EnsureSelectedSkill(host, skills);

        var grid = new GridContainer { Columns = 4 };
        grid.AddThemeConstantOverride("h_separation", 8);
        grid.AddThemeConstantOverride("v_separation", 8);
        foreach (SkillSnapshot sk in skills.Take(12))
        {
            grid.AddChild(MakeSkillTile(sk, host, compact: true));
        }
        rightVbox.AddChild(grid);

        // Selected skill + mastery bar
        SkillSnapshot? selected = skills.FirstOrDefault(s => s.Id == host.SelectedSkillId) ?? skills.FirstOrDefault();
        if (selected != null)
        {
            rightVbox.AddChild(MakeSelectedSkillBar(selected, host));
        }

        // Quick Spawner / Drop Codex strip
        rightVbox.AddChild(MakeSectionLabel(
            $"{Strings.Get("ribbon_codex_full", host.State.Language)} ({host.Bridge.CodexEntries.Count})",
            ChestTheme.InkGold));

        var searchInput = new LineEdit
        {
            Text = host.SearchQuery,
            PlaceholderText = Strings.Get("codex_search_ph", host.State.Language),
            ClearButtonEnabled = true
        };
        searchInput.AddThemeStyleboxOverride("normal", ChestTheme.MakeBox(ChestTheme.InputBg, ChestTheme.BorderIron, 8, 1, 10, 6));
        searchInput.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        searchInput.AddThemeFontSizeOverride("font_size", 13);
        searchInput.TextChanged += (string next) =>
        {
            host.SearchQuery = next;
            host.RebuildCurrentTab();
        };
        rightVbox.AddChild(searchInput);

        if (host.State.QolOnlyMode)
        {
            rightVbox.AddChild(MakeSectionLabel(Strings.Get("codex_qol_hint", host.State.Language), ChestTheme.BorderEmerald));
        }

        IReadOnlyList<CodexEntry> quickItems = TextNormalizer.FilterCodex(
            host.Bridge.CodexEntries, host.SearchQuery, CodexCategory.All, 4);
        var cardsRow = new HBoxContainer();
        cardsRow.AddThemeConstantOverride("separation", 8);
        foreach (CodexEntry entry in quickItems)
        {
            cardsRow.AddChild(MakeQuickCodexCard(entry, host));
        }
        rightVbox.AddChild(cardsRow);

        split.AddChild(rightChamber);
        return split;
    }

    private static Control BuildTimeMachineTab(IChestActions host)
    {
        var split = new HBoxContainer();
        split.AddThemeConstantOverride("separation", 16);
        split.SizeFlagsVertical = Control.SizeFlags.ExpandFill;

        // Left: Brass Chronometer Dial + Speed Selector
        PanelContainer left = MakeChamber(470f);
        var lv = new VBoxContainer();
        lv.AddThemeConstantOverride("separation", 12);
        left.AddChild(lv);

        lv.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_chronometer", host.State.Language),
            host.UiFont, 14, new Vector2(310f, 32f))));

        Control chrono = ChestWidgets.CreateBrassChronometer(
            () => host.State.TickSpeedMultiplier,
            host.UiFont,
            host.CycleSpeed);
        lv.AddChild(CenterControl(chrono));

        var spdRow = new HBoxContainer();
        spdRow.AddThemeConstantOverride("separation", 6);
        foreach (int spd in ModState.AllowedTickSpeeds)
        {
            bool act = host.State.TickSpeedMultiplier == spd;
            var btn = new Button { Text = $"{spd}x", SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
            ChestTheme.StyleButton(
                btn,
                act ? ChestTheme.EmeraldBtn : ChestTheme.SlateBtn,
                act ? ChestTheme.EmeraldBtnHover : ChestTheme.SlateBtnHover,
                act ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
                ChestTheme.InkPrimary, 14, 7, 6, 8);
            int sVal = spd;
            btn.Pressed += () => host.SetSpeed(sVal);
            spdRow.AddChild(btn);
        }
        lv.AddChild(spdRow);

        var noteLbl = new Label
        {
            Text = host.State.Language == UiLanguage.Ru
                ? "Ускоряет игровой цикл без просадок интерфейса и чисто сбрасывается по Alt+0."
                : "Accelerates game ticks without UI stutter and resets cleanly on Alt+0.",
            AutowrapMode = TextServer.AutowrapMode.WordSmart
        };
        noteLbl.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
        noteLbl.AddThemeFontSizeOverride("font_size", 13);
        lv.AddChild(noteLbl);
        split.AddChild(left);

        // Right: Offline Progress Jumps + Time of Day Console
        PanelContainer right = MakeChamber(0f);
        right.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        var rv = new VBoxContainer();
        rv.AddThemeConstantOverride("separation", 12);
        right.AddChild(rv);

        rv.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_offline", host.State.Language),
            host.UiFont, 14, new Vector2(310f, 32f))));

        rv.AddChild(MakeSectionLabel(Strings.Get("sec_offline", host.State.Language), ChestTheme.InkGold));
        var jumps = new[]
        {
            ("jump_1h", 1.0, host.State.Language == UiLanguage.Ru ? "Быстрый сбор добычи и XP за 1 час" : "Quick 1-hour loot and XP simulation"),
            ("jump_4h", 4.0, host.State.Language == UiLanguage.Ru ? "Рабочая смена фарма (4 часа)" : "Standard farming shift (4 hours)"),
            ("jump_12h", 12.0, host.State.Language == UiLanguage.Ru ? "Полный дневной цикл (12 часов)" : "Full half-day cycle (12 hours)"),
            ("jump_24h", 24.0, host.State.Language == UiLanguage.Ru ? "Сутки офлайн-прогресса в 1 клик" : "Full 24-hour offline progress in 1 click")
        };
        foreach (var (key, hrs, desc) in jumps)
        {
            var btn = new Button
            {
                Text = $"{Strings.Get(key, host.State.Language)}   |   {desc}",
                Alignment = HorizontalAlignment.Left
            };
            ChestTheme.StyleButton(btn, ChestTheme.BrassIngot, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 14, 9, 14, 7);
            double hVal = hrs;
            btn.Pressed += () => host.JumpOffline(hVal);
            rv.AddChild(btn);
        }

        rv.AddChild(MakeSectionLabel(Strings.Get("sec_tod", host.State.Language), ChestTheme.BorderEmerald));
        var todRow = new HBoxContainer();
        todRow.AddThemeConstantOverride("separation", 8);
        var presets = new[]
        {
            (TimeOfDayPreset.Auto, "tod_auto"),
            (TimeOfDayPreset.Morning, "tod_morning"),
            (TimeOfDayPreset.Day, "tod_day"),
            (TimeOfDayPreset.Sunset, "tod_sunset"),
            (TimeOfDayPreset.Night, "tod_night")
        };
        foreach (var (preset, key) in presets)
        {
            bool act = host.State.TimeOfDay == preset;
            var b = new Button { Text = Strings.Get(key, host.State.Language), SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
            ChestTheme.StyleButton(
                b,
                act ? ChestTheme.EmeraldBtn : ChestTheme.SlateBtn,
                act ? ChestTheme.EmeraldBtnHover : ChestTheme.SlateBtnHover,
                act ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
                ChestTheme.InkPrimary, 13, 8, 8, 7);
            TimeOfDayPreset pVal = preset;
            b.Pressed += () => host.SetTimeOfDay(pVal);
            todRow.AddChild(b);
        }
        rv.AddChild(todRow);

        // Currencies bonus strip on Time Machine tab
        rv.AddChild(MakeSectionLabel(Strings.Get("sec_currencies", host.State.Language), ChestTheme.InkGold));
        var curRow = new HBoxContainer();
        curRow.AddThemeConstantOverride("separation", 8);
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_gp", host.State.Language), () => host.GrantCurrency("GoldPieces", 1_000_000, "+1M GP")));
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_slayer", host.State.Language), () => host.GrantCurrency("SlayerCoins", 50_000, "+50K Slayer")));
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_prayer", host.State.Language), () => host.GrantCurrency("PrayerPoints", 50_000, "+50K Prayer")));
        curRow.AddChild(MakeIngotButton(Strings.Get("btn_slots", host.State.Language), () => host.AddBankSlots(50)));
        rv.AddChild(curRow);

        split.AddChild(right);
        return split;
    }

    private static Control BuildSkills25Tab(IChestActions host)
    {
        PanelContainer chamber = MakeChamber(0f);
        chamber.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        chamber.SizeFlagsVertical = Control.SizeFlags.ExpandFill;
        var vb = new VBoxContainer();
        vb.AddThemeConstantOverride("separation", 10);
        chamber.AddChild(vb);

        vb.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_skills_all", host.State.Language),
            host.UiFont, 14, new Vector2(440f, 32f))));

        List<SkillSnapshot> skills = host.Bridge.GetSkillSnapshots();
        EnsureSelectedSkill(host, skills);

        var scroll = new ScrollContainer
        {
            CustomMinimumSize = new Vector2(0f, 368f),
            SizeFlagsVertical = Control.SizeFlags.ExpandFill,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        var grid = new GridContainer { Columns = 5 };
        grid.AddThemeConstantOverride("h_separation", 7);
        grid.AddThemeConstantOverride("v_separation", 6);
        grid.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        foreach (SkillSnapshot sk in skills)
        {
            grid.AddChild(MakeSkillTile(sk, host, compact: true));
        }
        scroll.AddChild(grid);
        vb.AddChild(scroll);

        SkillSnapshot? selected = skills.FirstOrDefault(s => s.Id == host.SelectedSkillId) ?? skills.FirstOrDefault();
        if (selected != null)
        {
            vb.AddChild(MakeSelectedSkillBar(selected, host, showMasteryAndAll99: true));
        }
        return chamber;
    }

    private static Control BuildCodexTab(IChestActions host)
    {
        PanelContainer chamber = MakeChamber(0f);
        chamber.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        chamber.SizeFlagsVertical = Control.SizeFlags.ExpandFill;
        var vb = new VBoxContainer();
        vb.AddThemeConstantOverride("separation", 8);
        chamber.AddChild(vb);

        vb.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => $"{Strings.Get("ribbon_codex_full", host.State.Language)} ({host.Bridge.CodexEntries.Count})",
            host.UiFont, 14, new Vector2(420f, 32f))));

        // Top search + category pills + custom qty
        var topRow = new HBoxContainer();
        topRow.AddThemeConstantOverride("separation", 8);

        var search = new LineEdit
        {
            Text = host.SearchQuery,
            PlaceholderText = Strings.Get("codex_search_ph", host.State.Language),
            ClearButtonEnabled = true,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        search.AddThemeStyleboxOverride("normal", ChestTheme.MakeBox(ChestTheme.InputBg, ChestTheme.BorderGold, 8, 1, 10, 6));
        search.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        search.AddThemeFontSizeOverride("font_size", 14);
        search.TextChanged += (string txt) =>
        {
            host.SearchQuery = txt;
            host.RebuildCurrentTab();
        };
        topRow.AddChild(search);

        if (!host.State.QolOnlyMode)
        {
            var qtyLbl = new Label { Text = Strings.Get("spawn_custom", host.State.Language), VerticalAlignment = VerticalAlignment.Center };
            qtyLbl.AddThemeColorOverride("font_color", ChestTheme.InkGold);
            qtyLbl.AddThemeFontSizeOverride("font_size", 13);
            topRow.AddChild(qtyLbl);

            var qtyBox = new SpinBox { MinValue = 1, MaxValue = 1_000_000, Step = 1, Value = host.CustomSpawnQty, CustomMinimumSize = new Vector2(96f, 0f) };
            qtyBox.ValueChanged += (double v) => host.CustomSpawnQty = Math.Clamp((int)v, 1, 1_000_000);
            topRow.AddChild(qtyBox);
        }
        vb.AddChild(topRow);

        var catRow = new HBoxContainer();
        catRow.AddThemeConstantOverride("separation", 6);
        var cats = new[]
        {
            (CodexCategory.All, "cat_all"),
            (CodexCategory.Equipment, "cat_equip"),
            (CodexCategory.Food, "cat_food"),
            (CodexCategory.Resources, "cat_res"),
            (CodexCategory.RunesMagic, "cat_magic"),
            (CodexCategory.ChestsOther, "cat_other")
        };
        foreach (var (cat, key) in cats)
        {
            bool act = host.SelectedCategory == cat;
            var cb = new Button { Text = Strings.Get(key, host.State.Language) };
            ChestTheme.StyleButton(
                cb,
                act ? ChestTheme.EmeraldBtn : ChestTheme.SlateBtn,
                act ? ChestTheme.EmeraldBtnHover : ChestTheme.SlateBtnHover,
                act ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
                ChestTheme.InkPrimary, 13, 7, 12, 5);
            CodexCategory cVal = cat;
            cb.Pressed += () =>
            {
                host.SelectedCategory = cVal;
                host.RebuildCurrentTab();
            };
            catRow.AddChild(cb);
        }
        vb.AddChild(catRow);

        if (host.State.QolOnlyMode)
        {
            vb.AddChild(MakeSectionLabel(Strings.Get("codex_qol_hint", host.State.Language), ChestTheme.BorderEmerald));
        }

        IReadOnlyList<CodexEntry> items = TextNormalizer.FilterCodex(
            host.Bridge.CodexEntries, host.SearchQuery, host.SelectedCategory, 60);

        var scroll = new ScrollContainer
        {
            SizeFlagsVertical = Control.SizeFlags.ExpandFill,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        var listBox = new VBoxContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        listBox.AddThemeConstantOverride("separation", 6);
        foreach (CodexEntry entry in items)
        {
            listBox.AddChild(MakeFullCodexRow(entry, host));
        }
        scroll.AddChild(listBox);
        vb.AddChild(scroll);
        return chamber;
    }

    private static Control BuildSaveCloudTab(IChestActions host)
    {
        PanelContainer chamber = MakeChamber(0f);
        chamber.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        chamber.SizeFlagsVertical = Control.SizeFlags.ExpandFill;
        var vb = new VBoxContainer();
        vb.AddThemeConstantOverride("separation", 12);
        chamber.AddChild(vb);

        vb.AddChild(CenterControl(ChestWidgets.CreateMelvorRibbon(
            () => Strings.Get("ribbon_save_guard", host.State.Language),
            host.UiFont, 14, new Vector2(380f, 32f))));

        // Cloud vs Local status banner
        bool isCloud = host.Bridge.IsCloudSlotActive;
        var banner = new PanelContainer();
        banner.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            isCloud ? new Color(0.28f, 0.16f, 0.08f, 0.96f) : new Color(0.09f, 0.18f, 0.14f, 0.96f),
            isCloud ? ChestTheme.BorderGold : ChestTheme.BorderEmerald, 10, 2, 14, 10));
        var bLbl = new Label
        {
            Text = Strings.Get(isCloud ? "save_cloud_warn" : "save_local_ok", host.State.Language),
            AutowrapMode = TextServer.AutowrapMode.WordSmart
        };
        bLbl.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        bLbl.AddThemeFontSizeOverride("font_size", 14);
        banner.AddChild(bLbl);
        vb.AddChild(banner);

        // SaveString Backup actions
        var actRow = new HBoxContainer();
        actRow.AddThemeConstantOverride("separation", 10);
        var btnBackup = new Button { Text = Strings.Get("save_backup_now", host.State.Language), SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        ChestTheme.StyleButton(btnBackup, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderEmerald, ChestTheme.InkPrimary, 14, 8, 12, 10);
        btnBackup.Pressed += host.CreateBackupNow;

        var btnCopy = new Button { Text = Strings.Get("save_copy_str", host.State.Language), SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        ChestTheme.StyleButton(btnCopy, ChestTheme.BrassIngot, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 14, 8, 12, 10);
        btnCopy.Pressed += host.CopyBackupString;
        actRow.AddChild(btnBackup);
        actRow.AddChild(btnCopy);
        vb.AddChild(actRow);

        if (!string.IsNullOrEmpty(host.State.LastBackupPath))
        {
            var pathLbl = new Label { Text = host.State.LastBackupPath, AutowrapMode = TextServer.AutowrapMode.Arbitrary };
            pathLbl.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
            pathLbl.AddThemeFontSizeOverride("font_size", 12);
            vb.AddChild(pathLbl);
        }

        // Settings & Guards
        vb.AddChild(MakeRuneToggleRow(Strings.Get("mod_boss_guard", host.State.Language), "", host.State.ProtectQuestAndBoss, host.ToggleBossGuard));
        vb.AddChild(MakeRuneToggleRow(Strings.Get("opt_minihud", host.State.Language), "", host.State.MiniHudVisible, host.ToggleMiniHud));
        vb.AddChild(MakeRuneToggleRow(Strings.Get("opt_persist", host.State.Language), "", host.State.OptInPersist, host.TogglePersistPrefs));

        // Language & Scale quick controls
        var prefRow = new HBoxContainer();
        prefRow.AddThemeConstantOverride("separation", 10);
        var langBtn = new Button { Text = host.State.Language == UiLanguage.Ru ? "Язык интерфейса: Русский (переключить на EN)" : "UI Language: English (switch to RU)", SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        ChestTheme.StyleButton(langBtn, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkPrimary, 14, 8, 12, 8);
        langBtn.Pressed += host.ToggleLanguage;

        var scaleBtn = new Button { Text = $"{(host.State.Language == UiLanguage.Ru ? "Масштаб" : "Scale")}: {host.State.ScalePercent}%", CustomMinimumSize = new Vector2(180f, 0f) };
        ChestTheme.StyleButton(scaleBtn, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderIron, ChestTheme.InkGold, 14, 8, 12, 8);
        scaleBtn.Pressed += host.CycleScale;
        prefRow.AddChild(langBtn);
        prefRow.AddChild(scaleBtn);
        vb.AddChild(prefRow);

        // SafeGuard status (shows isolated disabled features only if a future patch breaks one)
        if (host.SafeGuard.DisabledFeatures.Count > 0)
        {
            string broken = string.Join(", ", host.SafeGuard.DisabledFeatures.Keys);
            vb.AddChild(MakeSectionLabel($"{Strings.Get("patch_disabled", host.State.Language)}: {broken}", ChestTheme.CrimsonBtnHover));
        }

        // Clean white-zone About footer (zero Boosty/prices)
        var aboutLbl = new Label { Text = Strings.Get("about_line", host.State.Language) };
        aboutLbl.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
        aboutLbl.AddThemeFontSizeOverride("font_size", 12);
        vb.AddChild(aboutLbl);
        return chamber;
    }

    private static PanelContainer MakeChamber(float minWidth)
    {
        var p = new PanelContainer();
        if (minWidth > 0f)
        {
            p.CustomMinimumSize = new Vector2(minWidth, 0f);
        }
        p.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(ChestTheme.ChestChamber, ChestTheme.BorderIron, 12, 2, 12, 10));
        return p;
    }

    private static Control CenterControl(Control child)
    {
        var h = new HBoxContainer { Alignment = BoxContainer.AlignmentMode.Center };
        h.AddChild(child);
        return h;
    }

    private static Label MakeSectionLabel(string text, Color color)
    {
        var lbl = new Label { Text = text };
        lbl.AddThemeColorOverride("font_color", color);
        lbl.AddThemeFontSizeOverride("font_size", 12);
        return lbl;
    }

    private static Button MakeRuneToggleRow(string label, string hotkey, bool active, Action onClick)
    {
        string diamond = active ? "◆" : "◇";
        string txt = string.IsNullOrEmpty(hotkey) ? $" {diamond}  {label}" : $" {diamond}  {label}   [{hotkey}]";
        var btn = new Button
        {
            Text = txt,
            Alignment = HorizontalAlignment.Left,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        ChestTheme.StyleButton(
            btn,
            active ? ChestTheme.CardActiveBg : ChestTheme.CardBg,
            active ? ChestTheme.CardActiveBg.Lightened(0.08f) : ChestTheme.SlateBtnHover,
            active ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
            ChestTheme.InkPrimary, 13, 8, 10, 5);
        btn.Pressed += onClick;
        return btn;
    }

    private static Button MakeIngotButton(string label, Action onClick)
    {
        var btn = new Button
        {
            Text = label,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        ChestTheme.StyleButton(btn, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 13, 8, 8, 8);
        btn.Pressed += onClick;
        return btn;
    }

    private static Control MakeSkillTile(SkillSnapshot sk, IChestActions host, bool compact)
    {
        bool selected = string.Equals(sk.Id, host.SelectedSkillId, StringComparison.OrdinalIgnoreCase);
        var panel = new PanelContainer
        {
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill,
            CustomMinimumSize = compact ? new Vector2(142f, 58f) : new Vector2(162f, 64f)
        };
        panel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            selected ? ChestTheme.CardActiveBg : ChestTheme.CardBg,
            selected ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
            8, 2, 7, 4));

        var vb = new VBoxContainer();
        vb.AddThemeConstantOverride("separation", 4);
        panel.AddChild(vb);

        var row = new HBoxContainer();
        row.AddThemeConstantOverride("separation", 6);
        Texture2D? icon = host.Bridge.GetSkillIcon(sk.Id);
        if (icon != null)
        {
            row.AddChild(new TextureRect
            {
                Texture = icon,
                CustomMinimumSize = new Vector2(28f, 28f),
                ExpandMode = TextureRect.ExpandModeEnum.IgnoreSize,
                StretchMode = TextureRect.StretchModeEnum.KeepAspectCentered,
                MouseFilter = Control.MouseFilterEnum.Ignore
            });
        }
        var tv = new VBoxContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        var nm = new Label
        {
            Text = sk.DisplayName,
            TextOverrunBehavior = TextServer.OverrunBehavior.TrimEllipsis
        };
        nm.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        nm.AddThemeFontSizeOverride("font_size", 12);

        var lv = new Label
        {
            Text = Strings.Format("skill_lvl_fmt", host.State.Language, sk.Level, sk.LevelCap)
        };
        lv.AddThemeColorOverride("font_color", ChestTheme.InkGold);
        lv.AddThemeFontSizeOverride("font_size", 12);
        tv.AddChild(nm);
        tv.AddChild(lv);
        row.AddChild(tv);
        vb.AddChild(row);

        var bar = new ProgressBar
        {
            MinValue = 0.0,
            MaxValue = 1.0,
            Value = Math.Clamp(sk.Level / (double)Math.Max(1, sk.LevelCap), 0.03, 1.0),
            ShowPercentage = false,
            CustomMinimumSize = new Vector2(0f, 7f),
            MouseFilter = Control.MouseFilterEnum.Ignore
        };
        bar.AddThemeStyleboxOverride("background", ChestTheme.MakeBox(ChestTheme.InputBg, ChestTheme.InputBg, 3, 0, 0, 0));
        bar.AddThemeStyleboxOverride("fill", ChestTheme.MakeBox(ChestTheme.BorderEmerald, ChestTheme.BorderEmerald, 3, 0, 0, 0));
        vb.AddChild(bar);

        panel.MouseDefaultCursorShape = Control.CursorShape.PointingHand;
        string skillId = sk.Id;
        panel.GuiInput += (InputEvent ev) =>
        {
            if (ev is InputEventMouseButton mb && mb.Pressed && mb.ButtonIndex == MouseButton.Left)
            {
                host.SelectedSkillId = skillId;
                host.RebuildCurrentTab();
            }
        };
        return panel;
    }

    private static Control MakeSelectedSkillBar(SkillSnapshot sk, IChestActions host, bool showMasteryAndAll99 = false)
    {
        var panel = new PanelContainer();
        panel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            new Color(0.110f, 0.141f, 0.133f, 0.98f), ChestTheme.BorderGold, 10, 2, 10, 8));

        var hb = new HBoxContainer();
        hb.AddThemeConstantOverride("separation", 8);
        panel.AddChild(hb);

        Texture2D? icon = host.Bridge.GetSkillIcon(sk.Id);
        if (icon != null)
        {
            hb.AddChild(new TextureRect
            {
                Texture = icon,
                CustomMinimumSize = new Vector2(36f, 36f),
                ExpandMode = TextureRect.ExpandModeEnum.IgnoreSize,
                StretchMode = TextureRect.StretchModeEnum.KeepAspectCentered
            });
        }

        var info = new VBoxContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        var title = new Label { Text = $"{sk.DisplayName}  -  {Strings.Format("skill_lvl_fmt", host.State.Language, sk.Level, sk.LevelCap)}" };
        title.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        title.AddThemeFontSizeOverride("font_size", 15);
        string subTxt = string.IsNullOrEmpty(sk.MasteryRankName)
            ? Strings.Get("mastery_none", host.State.Language)
            : Strings.Format("mastery_label", host.State.Language, sk.MasteryRankName, sk.MasteryPoints, sk.MasteryTotalPoints);
        var sub = new Label { Text = subTxt, TextOverrunBehavior = TextServer.OverrunBehavior.TrimEllipsis };
        sub.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
        sub.AddThemeFontSizeOverride("font_size", 12);
        info.AddChild(title);
        info.AddChild(sub);
        hb.AddChild(info);

        string id = sk.Id;
        var b1 = new Button { Text = Strings.Get("skill_add1", host.State.Language) };
        ChestTheme.StyleButton(b1, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderEmerald, ChestTheme.InkPrimary, 13, 7, 10, 6);
        b1.Pressed += () => host.BoostSkill(id, 1, false);

        var b10 = new Button { Text = Strings.Get("skill_add10", host.State.Language) };
        ChestTheme.StyleButton(b10, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderEmerald, ChestTheme.InkPrimary, 13, 7, 10, 6);
        b10.Pressed += () => host.BoostSkill(id, 10, false);

        var b99 = new Button { Text = Strings.Get("skill_max", host.State.Language) };
        ChestTheme.StyleButton(b99, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderGold, ChestTheme.InkPrimary, 13, 7, 10, 6);
        b99.Pressed += () => host.BoostSkill(id, 99, true);

        hb.AddChild(b1);
        hb.AddChild(b10);
        hb.AddChild(b99);

        if (showMasteryAndAll99)
        {
            var bm = new Button { Text = Strings.Get("mastery_boost", host.State.Language) };
            ChestTheme.StyleButton(bm, ChestTheme.BrassIngot, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 13, 7, 10, 6);
            bm.Pressed += () => host.BoostMastery(id, 500);
            hb.AddChild(bm);

            var ball = new Button { Text = Strings.Get("skill_all99", host.State.Language) };
            ChestTheme.StyleButton(ball, ChestTheme.CrimsonBtn, ChestTheme.CrimsonBtnHover, ChestTheme.BorderGold, ChestTheme.InkPrimary, 13, 7, 10, 6);
            ball.Pressed += host.MaxAllSkills;
            hb.AddChild(ball);
        }

        return panel;
    }

    private static Control MakeQuickCodexCard(CodexEntry entry, IChestActions host)
    {
        var card = new PanelContainer
        {
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill,
            CustomMinimumSize = new Vector2(142f, 108f)
        };
        card.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(ChestTheme.CardBg, ChestTheme.BorderIron, 9, 1, 8, 6));
        var vb = new VBoxContainer { Alignment = BoxContainer.AlignmentMode.Center };
        vb.AddThemeConstantOverride("separation", 4);
        card.AddChild(vb);

        Texture2D? icon = host.Bridge.GetItemIcon(entry.Id);
        if (icon != null)
        {
            vb.AddChild(CenterControl(new TextureRect
            {
                Texture = icon,
                CustomMinimumSize = new Vector2(36f, 36f),
                ExpandMode = TextureRect.ExpandModeEnum.IgnoreSize,
                StretchMode = TextureRect.StretchModeEnum.KeepAspectCentered
            }));
        }

        string title = string.IsNullOrWhiteSpace(entry.DisplayNameRu) ? entry.DisplayNameEn : entry.DisplayNameRu;
        var nm = new Label
        {
            Text = title,
            HorizontalAlignment = HorizontalAlignment.Center,
            TextOverrunBehavior = TextServer.OverrunBehavior.TrimEllipsis
        };
        nm.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        nm.AddThemeFontSizeOverride("font_size", 12);
        vb.AddChild(nm);

        string src = string.IsNullOrWhiteSpace(entry.DropSummaryRu)
            ? Strings.Format("codex_in_bank", host.State.Language, host.Bridge.GetBankItemQuantity(entry.Id))
            : entry.DropSummaryRu;
        var sub = new Label
        {
            Text = src,
            HorizontalAlignment = HorizontalAlignment.Center,
            TextOverrunBehavior = TextServer.OverrunBehavior.TrimEllipsis
        };
        sub.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
        sub.AddThemeFontSizeOverride("font_size", 11);
        vb.AddChild(sub);

        if (!host.State.QolOnlyMode)
        {
            string itemId = entry.Id;
            var btn = new Button { Text = host.State.Language == UiLanguage.Ru ? "+10 в банк" : "+10 Bank" };
            ChestTheme.StyleButton(btn, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderEmerald, ChestTheme.InkPrimary, 12, 6, 6, 4);
            btn.Pressed += () => host.SpawnCodexItem(itemId, 10);
            vb.AddChild(btn);
        }
        return card;
    }

    private static Control MakeFullCodexRow(CodexEntry entry, IChestActions host)
    {
        var panel = new PanelContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        panel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(ChestTheme.CardBg, ChestTheme.BorderIron, 8, 1, 10, 6));
        var hb = new HBoxContainer();
        hb.AddThemeConstantOverride("separation", 10);
        panel.AddChild(hb);

        Texture2D? icon = host.Bridge.GetItemIcon(entry.Id);
        if (icon != null)
        {
            hb.AddChild(new TextureRect
            {
                Texture = icon,
                CustomMinimumSize = new Vector2(36f, 36f),
                ExpandMode = TextureRect.ExpandModeEnum.IgnoreSize,
                StretchMode = TextureRect.StretchModeEnum.KeepAspectCentered
            });
        }

        var info = new VBoxContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        string title = string.IsNullOrWhiteSpace(entry.DisplayNameRu) ? entry.DisplayNameEn : entry.DisplayNameRu;
        int qty = host.Bridge.GetBankItemQuantity(entry.Id);
        var nm = new Label { Text = $"{title}  ({Strings.Format("codex_in_bank", host.State.Language, qty)})" };
        nm.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        nm.AddThemeFontSizeOverride("font_size", 14);
        string src = string.IsNullOrWhiteSpace(entry.DropSummaryRu)
            ? Strings.Get("codex_source_none", host.State.Language)
            : entry.DropSummaryRu;
        var sub = new Label { Text = src, TextOverrunBehavior = TextServer.OverrunBehavior.TrimEllipsis };
        sub.AddThemeColorOverride("font_color", ChestTheme.InkMuted);
        sub.AddThemeFontSizeOverride("font_size", 12);
        info.AddChild(nm);
        info.AddChild(sub);
        hb.AddChild(info);

        if (!host.State.QolOnlyMode)
        {
            string itemId = entry.Id;
            foreach (var (lbl, count) in new[] { ("+1", 1), ("+10", 10), ("+100", 100), ("+1K", 1000) })
            {
                var b = new Button { Text = lbl };
                ChestTheme.StyleButton(b, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderEmerald, ChestTheme.InkPrimary, 12, 6, 8, 5);
                int cVal = count;
                b.Pressed += () => host.SpawnCodexItem(itemId, cVal);
                hb.AddChild(b);
            }
            var bc = new Button { Text = "+" };
            ChestTheme.StyleButton(bc, ChestTheme.BrassIngot, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 12, 6, 8, 5);
            bc.Pressed += () => host.SpawnCodexItem(itemId, host.CustomSpawnQty);
            hb.AddChild(bc);
        }
        return panel;
    }

    private static void EnsureSelectedSkill(IChestActions host, List<SkillSnapshot> skills)
    {
        if (skills.Count == 0) return;
        if (string.IsNullOrEmpty(host.SelectedSkillId) || !skills.Any(s => s.Id == host.SelectedSkillId))
        {
            host.SelectedSkillId = skills[0].Id;
        }
    }

    private static string FormatTimeOfDay(TimeOfDayPreset preset, UiLanguage lang)
    {
        return preset switch
        {
            TimeOfDayPreset.Morning => Strings.Get("tod_morning", lang),
            TimeOfDayPreset.Day => Strings.Get("tod_day", lang),
            TimeOfDayPreset.Sunset => Strings.Get("tod_sunset", lang),
            TimeOfDayPreset.Night => Strings.Get("tod_night", lang),
            _ => Strings.Get("tod_auto", lang)
        };
    }
}
