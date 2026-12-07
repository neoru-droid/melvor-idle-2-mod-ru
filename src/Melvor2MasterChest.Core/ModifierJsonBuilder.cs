using System;
using System.Collections.Generic;
using System.Text.Json;

namespace Melvor2MasterChest.Core;

public static class ModifierJsonBuilder
{
    public sealed record GlobalModEntry(string StatGroup, double Value);

    public sealed record ComponentModEntry(
        string StatsType,
        string StatName,
        string EntityId,
        string ComponentId,
        double Value);

    public sealed record ModifierSpec(
        IReadOnlyList<GlobalModEntry> Global,
        IReadOnlyList<ComponentModEntry> Component)
    {
        public bool IsEmpty => Global.Count == 0 && Component.Count == 0;
    }

    public static ModifierSpec BuildSpec(ModState state)
    {
        var globals = new List<GlobalModEntry>();
        var components = new List<ComponentModEntry>();

        if (state.XpMultiplier > 1)
        {
            double bonus = Math.Clamp(state.XpMultiplier - 1, 1, 99);
            globals.Add(new GlobalModEntry("GlobalPercentXpGained", bonus));
        }

        if (state.GodMode)
        {
            components.Add(new ComponentModEntry(
                "MelvorBase:Character",
                "AttackDamageNegationChance",
                "MelvorBase:Combat",
                "Player",
                1.0));
        }

        if (state.AutoLootNoDeathPenalty)
        {
            components.Add(new ComponentModEntry(
                "MelvorBase:CombatAction",
                "NoDeathPenalty",
                "MelvorBase:Combat",
                "Action",
                1.0));
            components.Add(new ComponentModEntry(
                "MelvorBase:CombatLoot",
                "ItemDoublingChance",
                "MelvorBase:Combat",
                "Loot",
                1.0));
        }

        if (state.PreserveConsumables)
        {
            AddPreservationModifiers(components);
        }

        if (state.BankBonusSlots > 0)
        {
            components.Add(new ComponentModEntry(
                "MelvorBase:BankInventory",
                "FlatMaxStacks",
                "MelvorBase:Bank",
                "Inventory",
                state.BankBonusSlots));
        }

        return new ModifierSpec(globals, components);
    }

    public static string BuildJson(ModState state)
    {
        ModifierSpec spec = BuildSpec(state);
        var globalNodes = new List<object>(spec.Global.Count);
        foreach (GlobalModEntry g in spec.Global)
        {
            globalNodes.Add(new
            {
                StatGroup = g.StatGroup,
                Value = g.Value,
                Condition = (object?)null,
                Scaling = (object?)null
            });
        }

        var compNodes = new List<object>(spec.Component.Count);
        foreach (ComponentModEntry c in spec.Component)
        {
            compNodes.Add(new
            {
                Stat = new { StatsType = c.StatsType, Name = c.StatName },
                Value = c.Value,
                LocalContext = new
                {
                    Component = new { Entity = c.EntityId, Component = c.ComponentId }
                },
                FromContext = (object?)null,
                Condition = (object?)null,
                Scaling = (object?)null
            });
        }

        var root = new
        {
            Global = globalNodes,
            Component = compNodes,
            CombatEffect = Array.Empty<object>()
        };
        return JsonSerializer.Serialize(root);
    }

    private static void AddPreservationModifiers(List<ComponentModEntry> components)
    {
        components.Add(new ComponentModEntry(
            "MelvorBase:CombatFood", "FoodPreservationChance", "MelvorBase:Combat", "Food", 1.0));
        components.Add(new ComponentModEntry(
            "MelvorBase:AmmoConsumption", "AmmoPreservationChance", "MelvorBase:Combat", "Player", 1.0));
        components.Add(new ComponentModEntry(
            "MelvorBase:MagicSpell", "RunePreservationChance", "MelvorBase:Combat", "MagicSpells", 1.0));
        components.Add(new ComponentModEntry(
            "MelvorBase:Prayer", "CostPreservationChance", "MelvorBase:Combat", "Prayer", 1.0));
    }
}
