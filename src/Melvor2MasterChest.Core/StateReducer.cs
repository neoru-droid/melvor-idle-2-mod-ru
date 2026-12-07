using System;

namespace Melvor2MasterChest.Core;

public static class StateReducer
{
    public static ModState ApplyPreset(ModState current, PresetId preset)
    {
        return preset switch
        {
            PresetId.QolOnly => current with
            {
                QolOnlyMode = true,
                GodMode = false,
                OneHitKill = false,
                AutoLootNoDeathPenalty = true,
                PreserveConsumables = false,
                XpMultiplier = 1,
                TickSpeedMultiplier = 2,
                TimeOfDay = TimeOfDayPreset.Auto
            },
            PresetId.GodOfAres => current with
            {
                QolOnlyMode = false,
                GodMode = true,
                OneHitKill = false,
                AutoLootNoDeathPenalty = true,
                PreserveConsumables = true,
                XpMultiplier = 10,
                TickSpeedMultiplier = 5
            },
            PresetId.PanicReset => current with
            {
                QolOnlyMode = false,
                GodMode = false,
                OneHitKill = false,
                AutoLootNoDeathPenalty = false,
                PreserveConsumables = false,
                XpMultiplier = 1,
                TickSpeedMultiplier = 1,
                BankBonusSlots = 0,
                TimeOfDay = TimeOfDayPreset.Auto
            },
            _ => current
        };
    }

    public static ModState CycleXpMultiplier(ModState current)
    {
        int next = CycleArray(ModState.AllowedXpMultipliers, current.XpMultiplier);
        return current with { XpMultiplier = next, QolOnlyMode = false };
    }

    public static ModState CycleTickSpeed(ModState current)
    {
        int next = CycleArray(ModState.AllowedTickSpeeds, current.TickSpeedMultiplier);
        return current with { TickSpeedMultiplier = next };
    }

    public static ModState SetTickSpeed(ModState current, int speed)
    {
        int clamped = Math.Clamp(speed, 1, 20);
        return current with { TickSpeedMultiplier = clamped };
    }

    public static ModState CycleScale(ModState current)
    {
        int next = CycleArray(ModState.AllowedScales, ScaleLayout.NormalizeScale(current.ScalePercent));
        return current with { ScalePercent = next };
    }

    public static ModState ToggleLanguage(ModState current)
    {
        UiLanguage next = current.Language == UiLanguage.Ru ? UiLanguage.En : UiLanguage.Ru;
        return current with { Language = next };
    }

    public static ModState CycleTimeOfDay(ModState current)
    {
        TimeOfDayPreset next = current.TimeOfDay switch
        {
            TimeOfDayPreset.Auto => TimeOfDayPreset.Morning,
            TimeOfDayPreset.Morning => TimeOfDayPreset.Day,
            TimeOfDayPreset.Day => TimeOfDayPreset.Sunset,
            TimeOfDayPreset.Sunset => TimeOfDayPreset.Night,
            _ => TimeOfDayPreset.Auto
        };
        return current with { TimeOfDay = next };
    }

    public static double? GetSecondsForTimeOfDay(TimeOfDayPreset preset)
    {
        return preset switch
        {
            TimeOfDayPreset.Morning => 21600.0, // 06:00
            TimeOfDayPreset.Day => 43200.0,     // 12:00
            TimeOfDayPreset.Sunset => 61200.0,  // 17:00
            TimeOfDayPreset.Night => 82800.0,   // 23:00
            _ => null
        };
    }

    private static int CycleArray(int[] options, int current)
    {
        int idx = Array.IndexOf(options, current);
        if (idx < 0 || idx + 1 >= options.Length)
        {
            return options[0];
        }
        return options[idx + 1];
    }
}
