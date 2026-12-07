using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text.Json;
using GamesByMalcs.Melvor2;
using GamesByMalcs.Melvor2.Cloud;
using GamesByMalcs.Melvor2.Components.Characters;
using GamesByMalcs.Melvor2.Components.CombatAreas;
using GamesByMalcs.Melvor2.Components.CombatLoot;
using GamesByMalcs.Melvor2.Components.CurrencyWallets;
using GamesByMalcs.Melvor2.Components.Experience;
using GamesByMalcs.Melvor2.Components.Inventories;
using GamesByMalcs.Melvor2.Components.MasteryGuild;
using GamesByMalcs.Melvor2.Data;
using GamesByMalcs.Melvor2.Data.Currencies;
using GamesByMalcs.Melvor2.Data.DropTables;
using GamesByMalcs.Melvor2.Data.Items;
using GamesByMalcs.Melvor2.Entities;
using GamesByMalcs.Melvor2.Entities.Bank;
using GamesByMalcs.Melvor2.Entities.Combat;
using GamesByMalcs.Melvor2.Entities.TimeAndWeather;
using GamesByMalcs.Melvor2.Localization;
using GamesByMalcs.Melvor2.Modifiers;
using GamesByMalcs.Melvor2.Saves;
using Godot;
using Melvor2MasterChest.Core;

namespace Melvor2MasterChest;

internal sealed class MasterChestModifierSource : INamedObject
{
    public ILocalizedString DisplayName { get; } = new LocalizedString("Runic Master's Chest");
}

/// <summary>
/// Cached reflection helpers for non-public/internal properties on GamesByMalcs.Melvor2 types.
/// </summary>
internal static class ReflectMember
{
    private const BindingFlags AnyFlags =
        BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Instance | BindingFlags.Static;

    private static readonly Dictionary<(Type, string), PropertyInfo?> PropCache = new();
    private static readonly Dictionary<(Type, string), FieldInfo?> FieldCache = new();

    public static T? GetProp<T>(object? instance, string propName)
    {
        if (instance == null) return default;
        PropertyInfo? pi = ResolveProp(instance.GetType(), propName);
        if (pi == null) return default;
        object? val = pi.GetValue(instance);
        return val is T typed ? typed : default;
    }

    public static void SetProp(object? instance, string propName, object? value)
    {
        if (instance == null) return;
        PropertyInfo? pi = ResolveProp(instance.GetType(), propName);
        pi?.SetValue(instance, value);
    }

    public static T? GetStaticProp<T>(Type type, string propName)
    {
        PropertyInfo? pi = ResolveProp(type, propName);
        if (pi == null) return default;
        object? val = pi.GetValue(null);
        return val is T typed ? typed : default;
    }

    public static T? GetField<T>(object? instance, string fieldName)
    {
        if (instance == null) return default;
        var key = (instance.GetType(), fieldName);
        if (!FieldCache.TryGetValue(key, out FieldInfo? fi))
        {
            fi = instance.GetType().GetField(fieldName, AnyFlags);
            FieldCache[key] = fi;
        }
        if (fi == null) return default;
        object? val = fi.GetValue(instance);
        return val is T typed ? typed : default;
    }

    private static PropertyInfo? ResolveProp(Type type, string propName)
    {
        var key = (type, propName);
        if (!PropCache.TryGetValue(key, out PropertyInfo? pi))
        {
            pi = type.GetProperty(propName, AnyFlags);
            PropCache[key] = pi;
        }
        return pi;
    }
}

/// <summary>
/// Safe runtime bridge to GamesByMalcs.Melvor2.dll.
/// Handles game-instance lifecycle resets (Battle 1 -> Menu -> Battle 2),
/// save/load guards, native ModifierSystem application and clean Alt+0 rollback.
/// </summary>
internal sealed class MelvorGameBridge
{
    private readonly SceneTree _tree;
    private readonly TrainerSafeGuard _safeGuard;
    private readonly MasterChestModifierSource _modSource = new();

    private Main? _main;
    private Game? _boundGame;
    private ModifierValues? _appliedModifiers;
    private string _lastAppliedModJson = string.Empty;

    private bool _timeOfDayOverridden;
    private bool _savedSyncWithClock;
    private TimeSpan _savedTimeOfDay;

    private IReadOnlyList<CodexEntry> _codexCache = Array.Empty<CodexEntry>();
    private readonly Dictionary<string, Item> _itemLookup = new(StringComparer.OrdinalIgnoreCase);
    private readonly Dictionary<string, Texture2D?> _itemIconLookup = new(StringComparer.OrdinalIgnoreCase);
    private readonly Dictionary<string, Texture2D?> _skillIconLookup = new(StringComparer.OrdinalIgnoreCase);

    public MelvorGameBridge(SceneTree tree, TrainerSafeGuard safeGuard)
    {
        _tree = tree;
        _safeGuard = safeGuard;
    }

    public bool IsSaveLoaded => ResolveActiveGame() != null;
    public string CharacterName => ResolveActiveGame()?.CharacterName ?? string.Empty;
    public bool IsCloudSlotActive => ReflectMember.GetStaticProp<ISaveSource>(typeof(SaveManager), "ActiveSaveSource") is CloudSaveSource;
    public IReadOnlyList<CodexEntry> CodexEntries => _codexCache;

    public Game? ResolveActiveGame()
    {
        if (_main == null || !GodotObject.IsInstanceValid(_main))
        {
            _main = FindMainNode(_tree.Root);
        }
        GameDriver? driver = ReflectMember.GetProp<GameDriver>(_main, "GameDriver");
        Game? game = ReflectMember.GetProp<Game>(driver, "Game");
        if (game == null || !game.IsSaveLoaded)
        {
            if (_boundGame != null)
            {
                ResetBoundGameState();
            }
            return null;
        }

        if (!ReferenceEquals(game, _boundGame))
        {
            ResetBoundGameState();
            _boundGame = game;
            RebuildCodexIndex(game);
            StartupHook.LogDiag($"Bound active Game instance (Character='{game.CharacterName}', Items={_codexCache.Count})");
        }
        return game;
    }

    public bool IsSaveOrOfflineBusy()
    {
        GameDriver? driver = ReflectMember.GetProp<GameDriver>(_main, "GameDriver");
        if (driver == null) return true;
        if (!ReflectMember.GetProp<bool>(driver, "ShouldTick")) return true;
        if (ReflectMember.GetField<bool>(driver, "_isLocalSaving")) return true;
        if (ReflectMember.GetField<bool>(driver, "_isCloudSaving")) return true;

        object? appState = ReflectMember.GetProp<object>(_main, "State");
        if (appState != null && ReflectMember.GetProp<bool>(appState, "IsRunningLoadOffline"))
        {
            return true;
        }
        return false;
    }

    public void SyncModifiers(ModState state)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return;

        _safeGuard.TryRun("modifiers", () =>
        {
            ModifierSystem? mods = GetModifiers(game);
            DataManager? data = GetData(game);
            if (mods == null || data == null) return;

            ModifierJsonBuilder.ModifierSpec spec = ModifierJsonBuilder.BuildSpec(state);
            if (spec.IsEmpty)
            {
                RemoveAppliedModifiers(game);
                return;
            }

            string json = ModifierJsonBuilder.BuildJson(state);
            if (string.Equals(json, _lastAppliedModJson, StringComparison.Ordinal) && _appliedModifiers != null)
            {
                return;
            }

            RemoveAppliedModifiers(game);
            using JsonDocument doc = JsonDocument.Parse(json);
            var mv = new ModifierValues(data, doc.RootElement);
            mods.AddOrUpdate(_modSource, mv, 1.0);
            _appliedModifiers = mv;
            _lastAppliedModJson = json;
        }, out _);
    }

    public void SyncTimeOfDay(TimeOfDayPreset preset)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return;

        _safeGuard.TryRun("time_of_day", () =>
        {
            TimeAndWeatherEntity? tw = ReflectMember.GetProp<TimeAndWeatherEntity>(game, "TimeAndWeather");
            TimeOfDayComponent? tod = tw?.TimeOfDay;
            if (tod == null) return;

            double? targetSeconds = StateReducer.GetSecondsForTimeOfDay(preset);
            if (targetSeconds == null)
            {
                if (_timeOfDayOverridden)
                {
                    ReflectMember.SetProp(tod, "SyncWithSystemClock", _savedSyncWithClock);
                    tod.ToggleIncrementTimer(false);
                    tod.SetCurrentTime(_savedTimeOfDay);
                    _timeOfDayOverridden = false;
                }
                return;
            }

            if (!_timeOfDayOverridden)
            {
                _savedSyncWithClock = ReflectMember.GetProp<bool>(tod, "SyncWithSystemClock");
                _savedTimeOfDay = tod.CurrentTime;
                _timeOfDayOverridden = true;
            }

            ReflectMember.SetProp(tod, "SyncWithSystemClock", false);
            tod.ToggleIncrementTimer(true);
            tod.SetCurrentTime(TimeSpan.FromSeconds(targetSeconds.Value));
        }, out _);
    }

    public void RunPhysicsTick(ModState state)
    {
        if (!state.HasActiveGameplayMods)
        {
            return;
        }
        Game? game = ResolveActiveGame();
        if (game == null || IsSaveOrOfflineBusy())
        {
            return;
        }

        // 1. God Mode safety net (native AttackDamageNegationChance=1.0 handles hits; this catches DoT/effects without disabling enemy AI)
        if (state.GodMode)
        {
            _safeGuard.TryRun("god_mode", () =>
            {
                ICharacterHealth? hp = GetCombat(game)?.Player?.Health;
                if (hp != null && hp.Max > 0 && hp.Current < hp.Max)
                {
                    hp.Set(hp.Max);
                }
            }, out _);
        }

        // 2. One-Hit Kill with boss/dungeon/quest protection
        if (state.OneHitKill)
        {
            _safeGuard.TryRun("one_hit_kill", () =>
            {
                CombatEntity? combat = GetCombat(game);
                EnemyComponent? enemyComp = combat?.Enemy;
                Enemy? enemy = enemyComp?.Enemy;
                ICharacterHealth? ehp = enemyComp?.Health;
                if (enemy == null || ehp == null || ehp.Current <= 1) return;
                if (state.ProtectQuestAndBoss && IsProtectedBossOrQuestEnemy(combat!, enemy)) return;
                ehp.Set(1);
            }, out _);
        }

        // 3. Honest tick-rate acceleration (1x..20x) via native Game.PropagateTick()
        if (state.TickSpeedMultiplier > 1)
        {
            _safeGuard.TryRun("tick_speed", () =>
            {
                int extraTicks = Math.Clamp(state.TickSpeedMultiplier - 1, 0, 19);
                for (int i = 0; i < extraTicks; i++)
                {
                    if (IsSaveOrOfflineBusy()) break;
                    game.PropagateTick();
                }
            }, out _);
        }
    }

    public bool RequestOfflineJump(double hours)
    {
        Game? game = ResolveActiveGame();
        if (game == null || IsSaveOrOfflineBusy()) return false;
        return _safeGuard.TryRun("offline_jump", () =>
        {
            game.RequestOfflineHours(Math.Clamp(hours, 0.25, 24.0));
        }, out _);
    }

    public bool AddCurrency(string currencyLocalId, long amount)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return false;
        return _safeGuard.TryRun("currency", () =>
        {
            DataManager? data = GetData(game);
            BankEntity? bank = GetBank(game);
            if (data == null || bank == null) return;

            var reg = data.Database.GetRegistry<Currency>();
            Currency? target = null;
            foreach (Currency c in reg.GetAllObjects())
            {
                if (string.Equals(c.LocalId, currencyLocalId, StringComparison.OrdinalIgnoreCase)
                    || string.Equals(c.Id, currencyLocalId, StringComparison.OrdinalIgnoreCase))
                {
                    target = c;
                    break;
                }
            }
            if (target != null)
            {
                bank.Wallet.AddQuantity(target, amount);
            }
            else if (string.Equals(currencyLocalId, "GoldPieces", StringComparison.OrdinalIgnoreCase))
            {
                bank.Wallet.AddGoldPieces(amount);
            }
        }, out _);
    }

    public long GetCurrencyBalance(string currencyLocalId)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return 0;
        return _safeGuard.TryRun("currency_read", () =>
        {
            DataManager? data = GetData(game);
            BankEntity? bank = GetBank(game);
            if (data == null || bank == null) return 0L;

            var reg = data.Database.GetRegistry<Currency>();
            foreach (Currency c in reg.GetAllObjects())
            {
                if (string.Equals(c.LocalId, currencyLocalId, StringComparison.OrdinalIgnoreCase))
                {
                    return bank.Wallet.GetQuantity(c);
                }
            }
            return 0L;
        }, 0L);
    }

    public (int Used, int Max) GetBankSlotCounts()
    {
        Game? game = ResolveActiveGame();
        if (game == null) return (0, 0);
        return _safeGuard.TryRun("bank_slots", () =>
        {
            BankEntity? bank = GetBank(game);
            return bank == null ? (0, 0) : (bank.Inventory.StackCount, bank.Inventory.MaxStacks);
        }, (0, 0));
    }

    public List<SkillSnapshot> GetSkillSnapshots()
    {
        var list = new List<SkillSnapshot>(26);
        Game? game = ResolveActiveGame();
        if (game == null) return list;

        _safeGuard.TryRun("skills_read", () =>
        {
            var masteryMap = new Dictionary<string, MasteryGuildComponent>(StringComparer.OrdinalIgnoreCase);
            var masteryList = ReflectMember.GetProp<IEnumerable<IMasteryGuildEntity>>(game, "MasteryGuildEntities");
            if (masteryList != null)
            {
                foreach (IMasteryGuildEntity mg in masteryList)
                {
                    if (mg is GameEntity ge && mg.MasteryGuild != null)
                    {
                        masteryMap[ge.Id] = mg.MasteryGuild;
                    }
                }
            }

            var leveledList = ReflectMember.GetProp<IEnumerable<ILeveledEntity<ExperienceComponent>>>(game, "LeveledEntities");
            if (leveledList == null) return;

            foreach (ILeveledEntity<ExperienceComponent> leveled in leveledList)
            {
                if (leveled is not GameEntity entity) continue;
                ExperienceComponent exp = leveled.Experience;
                string id = entity.Id;
                string name = SafeDisplayName(entity.DisplayName, entity.LocalId);
                (double curProg, double reqProg) = exp.ProgressToNextLevel;
                double ratio = reqProg > 0.0 ? Math.Clamp(curProg / reqProg, 0.0, 1.0) : 1.0;

                string rankName = string.Empty;
                int mPts = 0;
                int mTotal = 0;
                if (masteryMap.TryGetValue(id, out MasteryGuildComponent? guild))
                {
                    rankName = guild.CurrentRank != null
                        ? SafeDisplayName(guild.CurrentRank.DisplayName, guild.CurrentRank.LocalId)
                        : string.Empty;
                    mPts = guild.CurrentPoints;
                    mTotal = guild.TotalTaskPoints;
                }

                if (!_skillIconLookup.ContainsKey(id))
                {
                    Texture2D? tex = entity.Icon;
                    if (tex == null && !string.IsNullOrEmpty(entity.IconPath) && ResourceLoader.Exists(entity.IconPath))
                    {
                        tex = ResourceLoader.Load<Texture2D>(entity.IconPath);
                    }
                    _skillIconLookup[id] = tex;
                }

                list.Add(new SkillSnapshot(
                    id, name, exp.Level, exp.LevelCap, exp.Xp, ratio, rankName, mPts, mTotal));
            }
        }, out _);

        return list;
    }

    public Texture2D? GetSkillIcon(string skillId) =>
        _skillIconLookup.TryGetValue(skillId, out Texture2D? tex) ? tex : null;

    public Texture2D? GetItemIcon(string itemId)
    {
        if (_itemIconLookup.TryGetValue(itemId, out Texture2D? cached))
        {
            return cached;
        }
        if (_itemLookup.TryGetValue(itemId, out Item? item))
        {
            Texture2D? tex = item.Icon;
            _itemIconLookup[itemId] = tex;
            return tex;
        }
        return null;
    }

    public int GetBankItemQuantity(string itemId)
    {
        Game? game = ResolveActiveGame();
        if (game == null || !_itemLookup.TryGetValue(itemId, out Item? item)) return 0;
        return _safeGuard.TryRun("bank_qty", () => GetBank(game)?.Inventory.GetQuantity(item) ?? 0, 0);
    }

    public bool SetSkillLevel(string skillId, int targetLevel, out int appliedLevel)
    {
        appliedLevel = 1;
        Game? game = ResolveActiveGame();
        if (game == null) return false;
        int resultLevel = 1;
        bool ok = _safeGuard.TryRun("skill_set", () =>
        {
            var leveledList = ReflectMember.GetProp<IEnumerable<ILeveledEntity<ExperienceComponent>>>(game, "LeveledEntities");
            if (leveledList == null) return;
            foreach (ILeveledEntity<ExperienceComponent> leveled in leveledList)
            {
                if (leveled is GameEntity ge && string.Equals(ge.Id, skillId, StringComparison.OrdinalIgnoreCase))
                {
                    ExperienceComponent exp = leveled.Experience;
                    int clamped = Math.Clamp(targetLevel, 1, Math.Max(99, exp.LevelCap));
                    double targetXp = exp.Table.GetXpForLevel(clamped) + 1.0;
                    exp.SetXp(targetXp);
                    resultLevel = exp.Level;
                    break;
                }
            }
        }, out _);
        appliedLevel = resultLevel;
        return ok;
    }

    public bool SetAllSkillsLevel(int targetLevel)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return false;
        return _safeGuard.TryRun("skill_all", () =>
        {
            var leveledList = ReflectMember.GetProp<IEnumerable<ILeveledEntity<ExperienceComponent>>>(game, "LeveledEntities");
            if (leveledList == null) return;
            foreach (ILeveledEntity<ExperienceComponent> leveled in leveledList)
            {
                ExperienceComponent exp = leveled.Experience;
                int clamped = Math.Clamp(targetLevel, 1, Math.Max(99, exp.LevelCap));
                double targetXp = exp.Table.GetXpForLevel(clamped) + 1.0;
                if (exp.Xp < targetXp)
                {
                    exp.SetXp(targetXp);
                }
            }
        }, out _);
    }

    public bool BoostMasteryGuild(string skillId, int pointsToAdd)
    {
        Game? game = ResolveActiveGame();
        if (game == null) return false;
        return _safeGuard.TryRun("mastery_boost", () =>
        {
            var masteryList = ReflectMember.GetProp<IEnumerable<IMasteryGuildEntity>>(game, "MasteryGuildEntities");
            if (masteryList == null) return;
            foreach (IMasteryGuildEntity mg in masteryList)
            {
                if (mg is GameEntity ge && string.Equals(ge.Id, skillId, StringComparison.OrdinalIgnoreCase))
                {
                    mg.MasteryGuild?.AddPoints(pointsToAdd);
                    break;
                }
            }
        }, out _);
    }

    public bool SpawnItem(string itemId, int quantity, out string itemName)
    {
        itemName = itemId;
        Game? game = ResolveActiveGame();
        if (game == null || !_itemLookup.TryGetValue(itemId, out Item? item)) return false;

        string display = SafePluralName(item.DisplayName, item.LocalId);
        itemName = display;
        return _safeGuard.TryRun("spawn_item", () =>
        {
            BankEntity? bank = GetBank(game);
            if (bank == null) return;
            int qty = Math.Clamp(quantity, 1, 1_000_000);
            bank.Inventory.AddQuantity(item, qty, AddItemFlags.Found);
        }, out _);
    }

    public bool CreateOfflineBackup(out string saveString, out string backupFilePath)
    {
        saveString = string.Empty;
        backupFilePath = string.Empty;
        Game? game = ResolveActiveGame();
        if (game == null) return false;

        string capturedStr = string.Empty;
        string capturedPath = string.Empty;
        bool ok = _safeGuard.TryRun("save_backup", () =>
        {
            game.LocalSave();
            string s = SaveManager.GetLocalSaveStringFromActiveId();
            if (string.IsNullOrWhiteSpace(s))
            {
                throw new InvalidOperationException("SaveString was empty");
            }
            string docs = System.Environment.GetFolderPath(System.Environment.SpecialFolder.MyDocuments);
            string backupDir = Path.Combine(docs, "MelvorIdle2_MasterChest_Backups");
            Directory.CreateDirectory(backupDir);
            string safeChar = string.Concat(game.CharacterName.Where(c => char.IsLetterOrDigit(c) || c == '_' || c == '-'));
            if (string.IsNullOrEmpty(safeChar)) safeChar = "Hero";
            string fileName = $"Melvor2_{safeChar}_{DateTime.Now:yyyyMMdd_HHmmss}_SaveString.txt";
            string fullPath = Path.Combine(backupDir, fileName);
            File.WriteAllText(fullPath, s);
            capturedStr = s;
            capturedPath = fullPath;
        }, out _);

        saveString = capturedStr;
        backupFilePath = capturedPath;
        return ok;
    }

    public void PanicResetAll(ModState resetState)
    {
        Game? game = ResolveActiveGame();
        if (game != null)
        {
            RemoveAppliedModifiers(game);
            SyncTimeOfDay(TimeOfDayPreset.Auto);
        }
        _ = resetState;
    }

    public (string PlayerHp, string EnemyName, string EnemyHp) GetCombatStatus()
    {
        Game? game = ResolveActiveGame();
        CombatEntity? combat = game != null ? GetCombat(game) : null;
        if (combat == null) return ("-", "-", "-");
        return _safeGuard.TryRun("combat_status", () =>
        {
            ICharacterHealth? php = combat.Player?.Health;
            string pStr = php != null ? $"{php.Current}/{php.Max}" : "-";
            Enemy? en = combat.Enemy?.Enemy;
            ICharacterHealth? ehp = combat.Enemy?.Health;
            string eName = en != null ? SafeDisplayName(en.DisplayName, en.LocalId) : "-";
            string eStr = (en != null && ehp != null) ? $"{ehp.Current}/{ehp.Max}" : "-";
            return (pStr, eName, eStr);
        }, ("-", "-", "-"));
    }

    private static ModifierSystem? GetModifiers(Game game) => ReflectMember.GetProp<ModifierSystem>(game, "Modifiers");
    private static DataManager? GetData(Game game) => ReflectMember.GetProp<DataManager>(game, "Data");
    private static BankEntity? GetBank(Game game) => ReflectMember.GetProp<BankEntity>(game, "Bank");
    private static CombatEntity? GetCombat(Game game) => ReflectMember.GetProp<CombatEntity>(game, "Combat");

    private void RemoveAppliedModifiers(Game game)
    {
        if (_appliedModifiers != null)
        {
            try
            {
                GetModifiers(game)?.Remove(_modSource);
            }
            catch
            {
                // Ignore if already detached during menu transition.
            }
            _appliedModifiers = null;
            _lastAppliedModJson = string.Empty;
        }
    }

    private void ResetBoundGameState()
    {
        _boundGame = null;
        _appliedModifiers = null;
        _lastAppliedModJson = string.Empty;
        _timeOfDayOverridden = false;
        _codexCache = Array.Empty<CodexEntry>();
        _itemLookup.Clear();
        _itemIconLookup.Clear();
        _skillIconLookup.Clear();
    }

    private static bool IsProtectedBossOrQuestEnemy(CombatEntity combat, Enemy enemy)
    {
        if (enemy.PauseOnSpawn) return true;
        ActiveCombatArea? area = combat.Areas?.CurrentArea;
        if (area?.Area != null && area.Area.GetType().Name.Contains("Dungeon", StringComparison.OrdinalIgnoreCase))
        {
            return true;
        }
        if (enemy.LocalId.Contains("Boss", StringComparison.OrdinalIgnoreCase)
            || enemy.LocalId.Contains("Quest", StringComparison.OrdinalIgnoreCase))
        {
            return true;
        }
        return false;
    }

    private void RebuildCodexIndex(Game game)
    {
        _itemLookup.Clear();
        _itemIconLookup.Clear();
        var dropSources = BuildDropSourceMap(game);
        var raw = new List<CodexEntry>(2000);

        _safeGuard.TryRun("codex_build", () =>
        {
            DataManager? data = GetData(game);
            BankEntity? bank = GetBank(game);
            if (data == null || bank == null) return;

            var itemsReg = data.Database.GetRegistry<Item>();
            foreach (Item item in itemsReg.GetAllObjects())
            {
                string id = item.Id;
                string localized = SafePluralName(item.DisplayName, item.LocalId);
                string fallbackEn = item.LocalId;
                CodexCategory cat = ClassifyItem(item);
                string drop = dropSources.TryGetValue(id, out string? src) ? src : string.Empty;
                int qty = bank.Inventory.GetQuantity(item);

                _itemLookup[id] = item;
                _itemIconLookup[id] = item.Icon;
                raw.Add(new CodexEntry(id, fallbackEn, localized, cat, drop, drop, string.Empty, qty));
            }
        }, out _);

        _codexCache = TextNormalizer.SanitizeAndDeduplicate(raw);
    }

    private static Dictionary<string, string> BuildDropSourceMap(Game game)
    {
        var map = new Dictionary<string, List<string>>(StringComparer.OrdinalIgnoreCase);
        try
        {
            DataManager? data = GetData(game);
            if (data == null) return new Dictionary<string, string>();
            var enemies = data.Database.GetRegistry<Enemy>();
            foreach (Enemy enemy in enemies.GetAllObjects())
            {
                CombatDrops? drops = enemy.Drops;
                if (drops == null) continue;
                string eName = SafeDisplayName(enemy.DisplayName, enemy.LocalId);

                foreach (var fixedItem in drops.FixedItems)
                {
                    AddDropHit(map, fixedItem.Item.Id, $"{eName} (100%)");
                }
                foreach (ItemDropTableChance tableChance in drops.ItemTables)
                {
                    if (tableChance.Table == null) continue;
                    foreach (WeightedItemDrop weighted in tableChance.Table.Items)
                    {
                        if (weighted.Item == null) continue;
                        AddDropHit(map, weighted.Item.Id, eName);
                    }
                }
            }
        }
        catch (Exception ex)
        {
            StartupHook.LogDiag($"BuildDropSourceMap partial skip: {ex.Message}");
        }

        var result = new Dictionary<string, string>(map.Count, StringComparer.OrdinalIgnoreCase);
        foreach (var kv in map)
        {
            result[kv.Key] = string.Join(", ", kv.Value.Distinct().Take(2));
        }
        return result;
    }

    private static void AddDropHit(Dictionary<string, List<string>> map, string itemId, string source)
    {
        if (!map.TryGetValue(itemId, out List<string>? list))
        {
            list = new List<string>(2);
            map[itemId] = list;
        }
        if (list.Count < 3)
        {
            list.Add(source);
        }
    }

    private static CodexCategory ClassifyItem(Item item)
    {
        string id = item.LocalId.ToLowerInvariant();
        if (id.Contains("rune") || id.Contains("essence") || id.Contains("wand") || id.Contains("staff"))
        {
            return CodexCategory.RunesMagic;
        }
        if (id.Contains("food") || id.Contains("fish") || id.Contains("shrimp") || id.Contains("lobster")
            || id.Contains("pie") || id.Contains("soup") || id.Contains("steak") || id.Contains("cooked")
            || id.Contains("potion"))
        {
            return CodexCategory.Food;
        }
        if (id.Contains("sword") || id.Contains("helm") || id.Contains("shield") || id.Contains("plate")
            || id.Contains("bow") || id.Contains("dagger") || id.Contains("axe") || id.Contains("ring")
            || id.Contains("amulet") || id.Contains("cape") || id.Contains("boots") || id.Contains("gloves")
            || id.Contains("pickaxe") || id.Contains("rod"))
        {
            return CodexCategory.Equipment;
        }
        if (id.Contains("log") || id.Contains("ore") || id.Contains("bar") || id.Contains("bone")
            || id.Contains("gem") || id.Contains("hide") || id.Contains("leather") || id.Contains("seed")
            || id.Contains("herb") || id.Contains("stone") || id.Contains("wood"))
        {
            return CodexCategory.Resources;
        }
        return CodexCategory.ChestsOther;
    }

    private static string SafeDisplayName(ILocalizedString? loc, string fallback)
    {
        if (loc == null) return fallback;
        try
        {
            string s = loc.ToString() ?? string.Empty;
            return string.IsNullOrWhiteSpace(s) ? fallback : s;
        }
        catch
        {
            return fallback;
        }
    }

    private static string SafePluralName(PluralString? loc, string fallback)
    {
        if (loc == null) return fallback;
        try
        {
            string s = loc.GetPluralText(1);
            return string.IsNullOrWhiteSpace(s) ? fallback : s;
        }
        catch
        {
            return fallback;
        }
    }

    private static Main? FindMainNode(Node? root)
    {
        if (root == null) return null;
        if (root is Main m) return m;
        int count = root.GetChildCount();
        for (int i = 0; i < count; i++)
        {
            Node child = root.GetChild(i);
            if (child is Main found) return found;
            Main? nested = FindMainNode(child);
            if (nested != null) return nested;
        }
        return null;
    }
}
