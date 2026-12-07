using System;

namespace Melvor2MasterChest.Core;

public enum HotkeyCommand
{
    None = 0,
    ToggleMenu = 1,
    CloseMenu = 2,
    ToggleGodMode = 3,
    ToggleOneHit = 4,
    ToggleAutoLoot = 5,
    TogglePreserve = 6,
    CycleTimeOfDay = 7,
    CycleXpMult = 8,
    CycleTickSpeed = 9,
    JumpOffline1h = 10,
    PanicReset = 11,
    PrevTab = 12,
    NextTab = 13
}

public readonly record struct HotkeyDecision(HotkeyCommand Command, bool ConsumeEvent);

public static class HotkeyRouter
{
    public const int KeyF1 = 4194332;
    public const int KeyF2 = 4194333;
    public const int KeyEscape = 4194305;
    public const int Key0 = 48;
    public const int Key1 = 49;
    public const int Key2 = 50;
    public const int Key3 = 51;
    public const int Key4 = 52;
    public const int Key5 = 53;
    public const int Key6 = 54;
    public const int Key7 = 55;
    public const int Key8 = 56;

    /// <summary>
    /// TrainerInputIsolationGuard:
    /// - When menu is CLOSED, only F1/F2 and Alt+0..8 are handled; normal gameplay keys are NEVER consumed.
    /// - When menu is OPEN, ESC closes the overlay and is consumed (never falls through to game pause).
    /// - When typing in search input, Alt shortcuts and navigation do not hijack typing except ESC/F1/F2.
    /// </summary>
    public static HotkeyDecision RouteKey(
        int keyCode,
        bool altPressed,
        bool menuOpen,
        bool searchInputFocused)
    {
        if (keyCode == KeyF1 || keyCode == KeyF2)
        {
            return new HotkeyDecision(HotkeyCommand.ToggleMenu, true);
        }

        if (keyCode == KeyEscape && menuOpen)
        {
            return new HotkeyDecision(HotkeyCommand.CloseMenu, true);
        }

        if (searchInputFocused)
        {
            return new HotkeyDecision(HotkeyCommand.None, false);
        }

        if (altPressed)
        {
            HotkeyCommand altCmd = MapAltKey(keyCode);
            if (altCmd != HotkeyCommand.None)
            {
                return new HotkeyDecision(altCmd, true);
            }
        }

        return new HotkeyDecision(HotkeyCommand.None, false);
    }

    public static HotkeyDecision RouteGamepadChord(bool leftStickPressed, bool rightStickPressed)
    {
        if (leftStickPressed && rightStickPressed)
        {
            return new HotkeyDecision(HotkeyCommand.ToggleMenu, true);
        }
        return new HotkeyDecision(HotkeyCommand.None, false);
    }

    private static HotkeyCommand MapAltKey(int keyCode)
    {
        return keyCode switch
        {
            Key0 => HotkeyCommand.PanicReset,
            Key1 => HotkeyCommand.ToggleGodMode,
            Key2 => HotkeyCommand.ToggleOneHit,
            Key3 => HotkeyCommand.ToggleAutoLoot,
            Key4 => HotkeyCommand.TogglePreserve,
            Key5 => HotkeyCommand.CycleTimeOfDay,
            Key6 => HotkeyCommand.CycleXpMult,
            Key7 => HotkeyCommand.CycleTickSpeed,
            Key8 => HotkeyCommand.JumpOffline1h,
            _ => HotkeyCommand.None
        };
    }
}
