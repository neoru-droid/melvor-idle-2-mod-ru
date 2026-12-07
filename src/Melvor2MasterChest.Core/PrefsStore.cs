using System;
using System.IO;
using System.Text.Json;

namespace Melvor2MasterChest.Core;

public sealed record PersistedPrefs(
    string Language,
    int ScalePercent,
    bool MiniHudVisible,
    bool OptInPersist,
    bool QolOnlyMode,
    bool ProtectQuestAndBoss);

public static class PrefsStore
{
    private static readonly JsonSerializerOptions JsonOpts = new() { WriteIndented = true };

    public static PersistedPrefs ExtractSafePrefs(ModState state)
    {
        return new PersistedPrefs(
            state.Language == UiLanguage.En ? "en" : "ru",
            ScaleLayout.NormalizeScale(state.ScalePercent),
            state.MiniHudVisible,
            state.OptInPersist,
            state.QolOnlyMode,
            state.ProtectQuestAndBoss);
    }

    /// <summary>
    /// Applies saved preferences to initial state.
    /// Combat/cheat toggles are NEVER auto-enabled on startup (MOD_MENU_STANDARD invariant #6).
    /// </summary>
    public static ModState ApplyLoadedPrefs(ModState defaults, PersistedPrefs? loaded)
    {
        if (loaded is null)
        {
            return defaults;
        }
        UiLanguage lang = string.Equals(loaded.Language, "en", StringComparison.OrdinalIgnoreCase)
            ? UiLanguage.En
            : UiLanguage.Ru;
        return defaults with
        {
            Language = lang,
            ScalePercent = ScaleLayout.NormalizeScale(loaded.ScalePercent),
            MiniHudVisible = loaded.MiniHudVisible,
            OptInPersist = loaded.OptInPersist,
            QolOnlyMode = loaded.OptInPersist && loaded.QolOnlyMode,
            ProtectQuestAndBoss = loaded.ProtectQuestAndBoss,
            GodMode = false,
            OneHitKill = false,
            AutoLootNoDeathPenalty = false,
            PreserveConsumables = false,
            XpMultiplier = 1,
            TickSpeedMultiplier = 1,
            BankBonusSlots = 0,
            TimeOfDay = TimeOfDayPreset.Auto
        };
    }

    public static void SaveToFile(string filePath, ModState state)
    {
        string? dir = Path.GetDirectoryName(filePath);
        if (!string.IsNullOrEmpty(dir))
        {
            Directory.CreateDirectory(dir);
        }
        string json = JsonSerializer.Serialize(ExtractSafePrefs(state), JsonOpts);
        File.WriteAllText(filePath, json);
    }

    public static PersistedPrefs? LoadFromFile(string filePath)
    {
        if (!File.Exists(filePath))
        {
            return null;
        }
        try
        {
            string raw = File.ReadAllText(filePath);
            return JsonSerializer.Deserialize<PersistedPrefs>(raw);
        }
        catch
        {
            return null;
        }
    }
}
