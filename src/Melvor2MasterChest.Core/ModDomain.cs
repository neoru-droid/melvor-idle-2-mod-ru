using System;
using System.Collections.Generic;

namespace Melvor2MasterChest.Core;

public enum UiLanguage
{
    Ru = 0,
    En = 1
}

public enum ChestTab
{
    CombatFlasks = 0,
    TimeMachine = 1,
    Skills25 = 2,
    CodexSpawner = 3,
    SaveCloud = 4
}

public enum PresetId
{
    QolOnly = 0,
    GodOfAres = 1,
    PanicReset = 2
}

public enum TimeOfDayPreset
{
    Auto = 0,
    Morning = 1,
    Day = 2,
    Sunset = 3,
    Night = 4
}

public enum CodexCategory
{
    All = 0,
    Equipment = 1,
    Food = 2,
    Resources = 3,
    RunesMagic = 4,
    ChestsOther = 5
}

public sealed record ModState
{
    public bool MenuOpen { get; init; }
    public ChestTab ActiveTab { get; init; } = ChestTab.CombatFlasks;
    public UiLanguage Language { get; init; } = UiLanguage.Ru;
    public int ScalePercent { get; init; } = 100;
    public bool MiniHudVisible { get; init; } = true;

    // Combat & survival
    public bool GodMode { get; init; }
    public bool OneHitKill { get; init; }
    public bool ProtectQuestAndBoss { get; init; } = true;
    public bool AutoLootNoDeathPenalty { get; init; }
    public bool PreserveConsumables { get; init; }

    // Progression & economy
    public int XpMultiplier { get; init; } = 1;
    public int TickSpeedMultiplier { get; init; } = 1;
    public int BankBonusSlots { get; init; }
    public TimeOfDayPreset TimeOfDay { get; init; } = TimeOfDayPreset.Auto;

    // QoL & safety
    public bool QolOnlyMode { get; init; }
    public bool OptInPersist { get; init; }
    public bool AutoBackupCompleted { get; init; }
    public bool IsCloudSaveActive { get; init; }
    public string LastBackupPath { get; init; } = string.Empty;

    public static readonly int[] AllowedXpMultipliers = { 1, 2, 5, 10, 25, 100 };
    public static readonly int[] AllowedTickSpeeds = { 1, 2, 3, 5, 10, 20 };
    public static readonly int[] AllowedScales = { 80, 100, 125 };

    public bool HasActiveGameplayMods =>
        GodMode
        || OneHitKill
        || AutoLootNoDeathPenalty
        || PreserveConsumables
        || XpMultiplier > 1
        || TickSpeedMultiplier > 1
        || BankBonusSlots > 0
        || TimeOfDay != TimeOfDayPreset.Auto;
}

public sealed record SkillSnapshot(
    string Id,
    string DisplayName,
    int Level,
    int LevelCap,
    double Xp,
    double ProgressRatio,
    string MasteryRankName,
    int MasteryPoints,
    int MasteryTotalPoints);

public sealed record CodexEntry(
    string Id,
    string DisplayNameEn,
    string DisplayNameRu,
    CodexCategory Category,
    string DropSummaryRu,
    string DropSummaryEn,
    string IconPath,
    int BankQuantity);

public sealed record ToastNotice(string Message, double RemainingSeconds, bool IsWarning);
