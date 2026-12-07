using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text.Json;
using Godot;
using Melvor2MasterChest.Core;

namespace Melvor2MasterChest;

/// <summary>
/// Main Godot 4 CanvasLayer orchestrator for "Runic Master's Chest".
/// Enforces all 10 MOD_MENU_STANDARD invariants:
/// F1/F2, Alt+1..8, Alt+0 rollback, ESC closes overlay without pausing game,
/// L3+R3 + D-pad navigation, 80%/100%/125% scaling, TrainerInputIsolationGuard,
/// TrainerSafeGuard, automatic SaveString backup before first mutation, and perf telemetry.
/// </summary>
internal sealed class MasterChestController : IChestActions
{
    private readonly SceneTree _tree;
    private readonly TrainerSafeGuard _safeGuard = new();
    private readonly MelvorGameBridge _bridge;
    private readonly PerfTelemetry _perf = new();
    private readonly string _prefsPath;

    private CanvasLayer? _layer;
    private ColorRect? _backdrop;
    private Control? _chestShell;
    private PanelContainer? _chestRoot;
    private Control? _titleRibbon;
    private HBoxContainer? _tabBar;
    private Control? _tabBodyHost;
    private HBoxContainer? _footerBar;
    private PanelContainer? _miniHudPanel;
    private Label? _miniHudLabel;
    private PanelContainer? _toastPanel;
    private Label? _toastLabel;
    private Font _font = ThemeDB.FallbackFont;

    private readonly List<Control> _animatedControls = new();
    private readonly HashSet<string> _scalesChecked = new();
    private readonly Dictionary<Key, bool> _prevKeyDown = new();
    private bool _prevL3R3;
    private bool _prevDpadLeft;
    private bool _prevDpadRight;

    private ModState _state = new();
    private ToastNotice? _toast;
    private double _animTime;
    private double _animRedrawAccum;
    private double _hudRefreshAccum;
    private double _qaPollAccum;
    private double _baselineFps;
    private double _overlayFps;
    private Vector2I _lastViewportSize;
    private string _cachedSaveString = string.Empty;

    public ModState State => _state;
    public MelvorGameBridge Bridge => _bridge;
    public TrainerSafeGuard SafeGuard => _safeGuard;
    public Font UiFont => _font;
    public double AnimTime => _animTime;
    public string SelectedSkillId { get; set; } = string.Empty;
    public string SearchQuery { get; set; } = string.Empty;
    public CodexCategory SelectedCategory { get; set; } = CodexCategory.All;
    public int CustomSpawnQty { get; set; } = 100;

    public MasterChestController(SceneTree tree)
    {
        _tree = tree;
        _bridge = new MelvorGameBridge(tree, _safeGuard);
        string docs = System.Environment.GetFolderPath(System.Environment.SpecialFolder.MyDocuments);
        _prefsPath = Path.Combine(docs, "MelvorIdle2_MasterChest_Backups", "master_chest_prefs.json");
    }

    public void Attach()
    {
        _font = ChestTheme.GetGameFont(_tree.Root);
        InitializeStateFromEnvironment();
        BuildCanvasLayer();

        _tree.ProcessFrame += OnProcessFrame;
        _tree.PhysicsFrame += OnPhysicsFrame;
        _tree.Root.WindowInput += OnWindowInput;
        _tree.Root.SizeChanged += ApplyResponsiveLayout;

        ApplyResponsiveLayout();
        RefreshAllUi();
    }

    public void RegisterAnimatedControl(Control ctrl) => _animatedControls.Add(ctrl);

    private void InitializeStateFromEnvironment()
    {
        Vector2 vp = _tree.Root.GetVisibleRect().Size;
        int recScale = ScaleLayout.ComputeRecommendedScale((int)vp.X, (int)vp.Y);
        string locale = TranslationServer.GetLocale() ?? string.Empty;
        UiLanguage detected = locale.StartsWith("ru", StringComparison.OrdinalIgnoreCase)
            ? UiLanguage.Ru
            : UiLanguage.En;

        _state = new ModState
        {
            Language = detected,
            ScalePercent = recScale,
            MiniHudVisible = true
        };

        PersistedPrefs? saved = PrefsStore.LoadFromFile(_prefsPath);
        if (saved != null)
        {
            _state = PrefsStore.ApplyLoadedPrefs(_state, saved);
        }
    }

    private void BuildCanvasLayer()
    {
        _layer = new CanvasLayer { Layer = 120, Name = "NeoruMasterChestLayer" };

        // Dimmed backdrop covering full viewport when chest is open
        _backdrop = new ColorRect
        {
            Color = ChestTheme.BackdropDim,
            Visible = false,
            MouseFilter = Control.MouseFilterEnum.Stop,
            FocusMode = Control.FocusModeEnum.All
        };
        _backdrop.SetAnchorsPreset(Control.LayoutPreset.FullRect);
        _backdrop.GuiInput += OnChestGuiInput;
        _layer.AddChild(_backdrop);

        // Fixed-size clipped shell guarantees ALL 5 tabs stay strictly inside 1240x760 (45.45% footprint)
        _chestShell = new Control
        {
            Visible = false,
            ClipContents = true,
            FocusMode = Control.FocusModeEnum.All,
            Size = new Vector2(ScaleLayout.BaseChestWidth, ScaleLayout.BaseChestHeight),
            CustomMinimumSize = new Vector2(ScaleLayout.BaseChestWidth, ScaleLayout.BaseChestHeight)
        };
        _chestShell.GuiInput += OnChestGuiInput;

        // Centered forged-iron chest frame inside fixed shell with generous corner clearance
        _chestRoot = new PanelContainer();
        _chestRoot.SetAnchorsPreset(Control.LayoutPreset.FullRect);
        _chestRoot.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            ChestTheme.ChestOuter, ChestTheme.BorderGold, 18, 3, 28, 18));
        _chestShell.AddChild(_chestRoot);

        var inner = new VBoxContainer();
        inner.AddThemeConstantOverride("separation", 9);
        inner.SizeFlagsVertical = Control.SizeFlags.ExpandFill;
        inner.SizeFlagsHorizontal = Control.SizeFlags.ExpandFill;
        _chestRoot.AddChild(inner);

        // Top parchment title ribbon
        var headerRow = new HBoxContainer();
        headerRow.AddThemeConstantOverride("separation", 10);
        headerRow.Alignment = BoxContainer.AlignmentMode.Center;

        _titleRibbon = ChestWidgets.CreateMelvorRibbon(
            () => $"{Strings.Get("title", _state.Language)}  [EN / RU]",
            _font, 20, new Vector2(560f, 38f),
            ChestTheme.LoadResTexture("res://Assets/Icons/MelvorIcon.png"));
        headerRow.AddChild(_titleRibbon);
        inner.AddChild(headerRow);

        // 5 carved tab buttons
        _tabBar = new HBoxContainer();
        _tabBar.AddThemeConstantOverride("separation", 10);
        inner.AddChild(_tabBar);

        // Tab content host (clipped to remaining height so footer never overflows)
        _tabBodyHost = new VBoxContainer
        {
            ClipContents = true,
            SizeFlagsVertical = Control.SizeFlags.ExpandFill,
            SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
        };
        inner.AddChild(_tabBodyHost);

        // Footer bar (3 presets + Save/Cloud status + Language + Scale)
        _footerBar = new HBoxContainer();
        _footerBar.AddThemeConstantOverride("separation", 10);
        inner.AddChild(_footerBar);

        // Forged gold corner brackets drawn cleanly on top of shell
        _chestShell.AddChild(ChestWidgets.CreateChestCornerFrame());
        _layer.AddChild(_chestShell);

        // Compact live Mini-HUD badge in top-right (never covers Golbin or hero stats)
        _miniHudPanel = new PanelContainer
        {
            Visible = false,
            MouseDefaultCursorShape = Control.CursorShape.PointingHand
        };
        _miniHudPanel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            new Color(0.08f, 0.10f, 0.11f, 0.90f), ChestTheme.BorderGold, 10, 2, 12, 6));
        _miniHudLabel = new Label { Text = "F1" };
        _miniHudLabel.AddThemeColorOverride("font_color", ChestTheme.InkGold);
        _miniHudLabel.AddThemeFontSizeOverride("font_size", 13);
        _miniHudPanel.AddChild(_miniHudLabel);
        _miniHudPanel.GuiInput += (InputEvent ev) =>
        {
            if (ev is InputEventMouseButton mb && mb.Pressed && mb.ButtonIndex == MouseButton.Left)
            {
                ToggleMenuOpen();
            }
        };
        _layer.AddChild(_miniHudPanel);

        // Toast notification pill at bottom center
        _toastPanel = new PanelContainer
        {
            Visible = false,
            MouseFilter = Control.MouseFilterEnum.Ignore
        };
        _toastPanel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            new Color(0.08f, 0.14f, 0.12f, 0.95f), ChestTheme.BorderEmerald, 10, 2, 16, 8));
        _toastLabel = new Label();
        _toastLabel.AddThemeColorOverride("font_color", ChestTheme.InkPrimary);
        _toastLabel.AddThemeFontSizeOverride("font_size", 14);
        _toastPanel.AddChild(_toastLabel);
        _layer.AddChild(_toastPanel);

        _tree.Root.AddChild(_layer);
    }

    private void OnWindowInput(InputEvent ev)
    {
        if (!_state.MenuOpen) return;
        if (ev is InputEventKey keyEv && keyEv.Pressed && !keyEv.Echo)
        {
            if (keyEv.Keycode == Key.Escape)
            {
                // WindowInput fires before Viewport::push_input resets handled state;
                // ensure focus sits inside our overlay so OnChestGuiInput consumes ESC
                // inside push_input before the game's _UnhandledInput opens PauseOverlay.
                Control? owner = _tree.Root.GuiGetFocusOwner();
                if (_chestShell != null && (owner == null || (owner != _chestShell && owner != _backdrop && !_chestShell.IsAncestorOf(owner))))
                {
                    _chestShell.GrabFocus();
                }
                return;
            }
            bool searchFocused = _tree.Root.GuiGetFocusOwner() is LineEdit;
            HotkeyDecision dec = HotkeyRouter.RouteKey(
                (int)keyEv.Keycode,
                keyEv.AltPressed,
                _state.MenuOpen,
                searchFocused);
            if (dec.ConsumeEvent)
            {
                _tree.Root.SetInputAsHandled();
                ExecuteHotkeyCommand(dec.Command);
            }
        }
    }

    private void OnChestGuiInput(InputEvent ev)
    {
        if (!_state.MenuOpen) return;
        if (ev is InputEventKey keyEv && keyEv.Pressed && !keyEv.Echo && keyEv.Keycode == Key.Escape)
        {
            _chestShell?.AcceptEvent();
            _backdrop?.AcceptEvent();
            _tree.Root.SetInputAsHandled();
            SetMenuOpen(false);
        }
    }

    private void OnProcessFrame()
    {
        long t0 = Stopwatch.GetTimestamp();
        double dt = 1.0 / Math.Max(30.0, Engine.GetFramesPerSecond());

        // Check viewport size changes (e.g. resizing to 1280x800 Deck or 1920x1080)
        Vector2I vp = (Vector2I)_tree.Root.GetVisibleRect().Size;
        if (vp != _lastViewportSize && vp.X > 100 && vp.Y > 100)
        {
            _lastViewportSize = vp;
            ApplyResponsiveLayout();
        }

        // Poll hotkeys only when game window is focused (TrainerInputIsolationGuard)
        if (DisplayServer.WindowIsFocused(0))
        {
            PollKeyboardAndGamepad();
        }

        // Keep game modifiers synced if save transitions occur
        if (_bridge.IsSaveLoaded)
        {
            _bridge.SyncModifiers(_state);
            if (_state.TimeOfDay != TimeOfDayPreset.Auto)
            {
                _bridge.SyncTimeOfDay(_state.TimeOfDay);
            }
        }

        // Update toast timer
        if (_toast != null)
        {
            double rem = _toast.RemainingSeconds - dt;
            if (rem <= 0.0)
            {
                _toast = null;
                if (_toastPanel != null) _toastPanel.Visible = false;
            }
            else
            {
                _toast = _toast with { RemainingSeconds = rem };
            }
        }

        // Animate liquid flasks ONLY while menu is open (~20 fps throttled; 0.00 ms idle when closed!)
        if (_state.MenuOpen)
        {
            _animTime += dt;
            _animRedrawAccum += dt;
            if (_animRedrawAccum >= 0.05)
            {
                _animRedrawAccum = 0.0;
                foreach (Control ctrl in _animatedControls)
                {
                    if (GodotObject.IsInstanceValid(ctrl) && ctrl.IsVisibleInTree())
                    {
                        ctrl.QueueRedraw();
                    }
                }
            }
            double paintMs = (Stopwatch.GetTimestamp() - t0) * 1000.0 / Stopwatch.Frequency;
            _perf.RecordPaintMs(paintMs);
            double fps = Engine.GetFramesPerSecond();
            if (fps > 10.0)
            {
                _overlayFps = _overlayFps <= 1.0 ? fps : (_overlayFps * 0.92 + fps * 0.08);
                _perf.RecordFps(_baselineFps, _overlayFps);
            }
        }
        else
        {
            double fps = Engine.GetFramesPerSecond();
            if (fps > 10.0)
            {
                _baselineFps = _baselineFps <= 1.0 ? fps : (_baselineFps * 0.95 + fps * 0.05);
            }
        }

        // Refresh compact mini-HUD ~2 times per second
        _hudRefreshAccum += dt;
        if (_hudRefreshAccum >= 0.45)
        {
            _hudRefreshAccum = 0.0;
            UpdateMiniHud();
        }

        // Local QA command bridge (active only if local temp file exists)
        _qaPollAccum += dt;
        if (_qaPollAccum >= 0.35)
        {
            _qaPollAccum = 0.0;
            PollLocalQaCommandFile();
        }
    }

    private void OnPhysicsFrame()
    {
        if (!_state.HasActiveGameplayMods)
        {
            return;
        }
        long t0 = Stopwatch.GetTimestamp();
        _bridge.RunPhysicsTick(_state);
        double elapsedMs = (Stopwatch.GetTimestamp() - t0) * 1000.0 / Stopwatch.Frequency;
        _perf.RecordTickMs(elapsedMs);
    }

    private void PollKeyboardAndGamepad()
    {
        bool searchFocused = _state.MenuOpen && _tree.Root.GuiGetFocusOwner() is LineEdit;
        bool alt = Input.IsKeyPressed(Key.Alt);

        Key[] watched =
        {
            Key.F1, Key.F2, Key.Key0, Key.Key1, Key.Key2,
            Key.Key3, Key.Key4, Key.Key5, Key.Key6, Key.Key7, Key.Key8
        };

        foreach (Key k in watched)
        {
            bool down = Input.IsKeyPressed(k);
            bool wasDown = _prevKeyDown.TryGetValue(k, out bool prev) && prev;
            _prevKeyDown[k] = down;

            if (!down || wasDown) continue;
            if (k != Key.F1 && k != Key.F2 && !alt) continue;

            HotkeyDecision dec = HotkeyRouter.RouteKey((int)k, alt, _state.MenuOpen, searchFocused);
            if (dec.Command != HotkeyCommand.None)
            {
                ExecuteHotkeyCommand(dec.Command);
            }
        }

        // Steam Deck / Gamepad: L3 + R3 toggles overlay, D-pad Left/Right switches tabs while open
        bool l3r3 = Input.IsJoyButtonPressed(0, JoyButton.LeftStick)
            && Input.IsJoyButtonPressed(0, JoyButton.RightStick);
        if (l3r3 && !_prevL3R3)
        {
            ToggleMenuOpen();
        }
        _prevL3R3 = l3r3;

        if (_state.MenuOpen)
        {
            bool dLeft = Input.IsJoyButtonPressed(0, JoyButton.DpadLeft);
            bool dRight = Input.IsJoyButtonPressed(0, JoyButton.DpadRight);
            if (dLeft && !_prevDpadLeft) ShiftTab(-1);
            if (dRight && !_prevDpadRight) ShiftTab(1);
            _prevDpadLeft = dLeft;
            _prevDpadRight = dRight;
        }
    }

    private void ExecuteHotkeyCommand(HotkeyCommand cmd)
    {
        switch (cmd)
        {
            case HotkeyCommand.ToggleMenu: ToggleMenuOpen(); break;
            case HotkeyCommand.CloseMenu: SetMenuOpen(false); break;
            case HotkeyCommand.ToggleGodMode: ToggleGodMode(); break;
            case HotkeyCommand.ToggleOneHit: ToggleOneHit(); break;
            case HotkeyCommand.ToggleAutoLoot: ToggleAutoLoot(); break;
            case HotkeyCommand.TogglePreserve: TogglePreserve(); break;
            case HotkeyCommand.CycleTimeOfDay: CycleTimeOfDay(); break;
            case HotkeyCommand.CycleXpMult: CycleXp(); break;
            case HotkeyCommand.CycleTickSpeed: CycleSpeed(); break;
            case HotkeyCommand.JumpOffline1h: JumpOffline(1.0); break;
            case HotkeyCommand.PanicReset: ApplyPreset(PresetId.PanicReset); break;
            case HotkeyCommand.PrevTab: ShiftTab(-1); break;
            case HotkeyCommand.NextTab: ShiftTab(1); break;
        }
    }

    private void ToggleMenuOpen() => SetMenuOpen(!_state.MenuOpen);

    private void SetMenuOpen(bool open)
    {
        if (_state.MenuOpen == open) return;
        _state = _state with { MenuOpen = open };
        if (_backdrop != null) _backdrop.Visible = open;
        if (_chestShell != null) _chestShell.Visible = open;
        if (open)
        {
            _state = _state with { IsCloudSaveActive = _bridge.IsCloudSlotActive };
            ApplyResponsiveLayout();
            RefreshAllUi();
            _chestShell?.GrabFocus();
        }
        else
        {
            _tree.Root.GuiReleaseFocus();
        }
        UpdateMiniHud();
    }

    private void ShiftTab(int delta)
    {
        int next = ((int)_state.ActiveTab + delta + 5) % 5;
        SelectTab((ChestTab)next);
    }

    private void SelectTab(ChestTab tab)
    {
        _state = _state with { ActiveTab = tab };
        RefreshAllUi();
    }

    private void EnsureAutoBackupBeforeMutation()
    {
        if (_state.AutoBackupCompleted || !_bridge.IsSaveLoaded) return;
        if (_bridge.CreateOfflineBackup(out string str, out string path))
        {
            _cachedSaveString = str;
            _state = _state with
            {
                AutoBackupCompleted = true,
                LastBackupPath = path,
                IsCloudSaveActive = _bridge.IsCloudSlotActive
            };
        }
    }

    public void ToggleGodMode()
    {
        EnsureAutoBackupBeforeMutation();
        _state = _state with { GodMode = !_state.GodMode, QolOnlyMode = false };
        _bridge.SyncModifiers(_state);
        ShowToast($"{Strings.Get("flask_god", _state.Language)}: {(_state.GodMode ? "ON" : "OFF")}");
        RefreshAllUi();
    }

    public void ToggleOneHit()
    {
        EnsureAutoBackupBeforeMutation();
        _state = _state with { OneHitKill = !_state.OneHitKill, QolOnlyMode = false };
        ShowToast($"{Strings.Get("hud_ohk", _state.Language)}: {(_state.OneHitKill ? "ON" : "OFF")}");
        RefreshAllUi();
    }

    public void ToggleBossGuard()
    {
        _state = _state with { ProtectQuestAndBoss = !_state.ProtectQuestAndBoss };
        PersistPrefsIfEnabled();
        RefreshAllUi();
    }

    public void ToggleAutoLoot()
    {
        EnsureAutoBackupBeforeMutation();
        _state = _state with { AutoLootNoDeathPenalty = !_state.AutoLootNoDeathPenalty };
        _bridge.SyncModifiers(_state);
        ShowToast($"{Strings.Get("mod_autoloot", _state.Language)}: {(_state.AutoLootNoDeathPenalty ? "ON" : "OFF")}");
        RefreshAllUi();
    }

    public void TogglePreserve()
    {
        EnsureAutoBackupBeforeMutation();
        _state = _state with { PreserveConsumables = !_state.PreserveConsumables, QolOnlyMode = false };
        _bridge.SyncModifiers(_state);
        ShowToast($"{Strings.Get("mod_preserve", _state.Language)}: {(_state.PreserveConsumables ? "ON" : "OFF")}");
        RefreshAllUi();
    }

    public void CycleXp()
    {
        EnsureAutoBackupBeforeMutation();
        _state = StateReducer.CycleXpMultiplier(_state);
        _bridge.SyncModifiers(_state);
        ShowToast($"{Strings.Get("flask_xp", _state.Language)}: x{_state.XpMultiplier}");
        RefreshAllUi();
    }

    public void CycleSpeed()
    {
        EnsureAutoBackupBeforeMutation();
        _state = StateReducer.CycleTickSpeed(_state);
        ShowToast($"{Strings.Get("flask_speed", _state.Language)}: {_state.TickSpeedMultiplier}x");
        RefreshAllUi();
    }

    public void SetSpeed(int speed)
    {
        EnsureAutoBackupBeforeMutation();
        _state = StateReducer.SetTickSpeed(_state, speed);
        ShowToast($"{Strings.Get("flask_speed", _state.Language)}: {_state.TickSpeedMultiplier}x");
        RefreshAllUi();
    }

    public void CycleTimeOfDay()
    {
        _state = StateReducer.CycleTimeOfDay(_state);
        _bridge.SyncTimeOfDay(_state.TimeOfDay);
        ShowToast($"{Strings.Get("sec_tod", _state.Language)} {_state.TimeOfDay}");
        RefreshAllUi();
    }

    public void SetTimeOfDay(TimeOfDayPreset preset)
    {
        _state = _state with { TimeOfDay = preset };
        _bridge.SyncTimeOfDay(preset);
        ShowToast($"{Strings.Get("sec_tod", _state.Language)} {preset}");
        RefreshAllUi();
    }

    public void JumpOffline(double hours)
    {
        EnsureAutoBackupBeforeMutation();
        if (_bridge.RequestOfflineJump(hours))
        {
            SetMenuOpen(false);
            ShowToast(Strings.Format("toast_offline", _state.Language, (int)hours));
        }
    }

    public void GrantCurrency(string localId, long amount, string label)
    {
        EnsureAutoBackupBeforeMutation();
        if (_bridge.AddCurrency(localId, amount))
        {
            ShowToast(Strings.Format("toast_currency", _state.Language, label));
            RefreshAllUi();
        }
    }

    public void AddBankSlots(int delta)
    {
        EnsureAutoBackupBeforeMutation();
        _state = _state with { BankBonusSlots = Math.Clamp(_state.BankBonusSlots + delta, 0, 2000) };
        _bridge.SyncModifiers(_state);
        ShowToast($"+{delta} Bank Slots (total +{_state.BankBonusSlots})");
        RefreshAllUi();
    }

    public void BoostSkill(string skillId, int deltaLevels, bool toMax)
    {
        EnsureAutoBackupBeforeMutation();
        SkillSnapshot? cur = _bridge.GetSkillSnapshots().FirstOrDefault(s => s.Id == skillId);
        if (cur == null) return;
        int target = toMax ? Math.Max(99, cur.LevelCap) : cur.Level + deltaLevels;
        if (_bridge.SetSkillLevel(skillId, target, out int applied))
        {
            ShowToast(Strings.Format("toast_skill_up", _state.Language, cur.DisplayName, applied));
            RefreshAllUi();
        }
    }

    public void MaxAllSkills()
    {
        EnsureAutoBackupBeforeMutation();
        if (_bridge.SetAllSkillsLevel(99))
        {
            ShowToast(Strings.Get("skill_all99", _state.Language));
            RefreshAllUi();
        }
    }

    public void BoostMastery(string skillId, int points)
    {
        EnsureAutoBackupBeforeMutation();
        if (_bridge.BoostMasteryGuild(skillId, points))
        {
            ShowToast(Strings.Format("toast_mastery_up", _state.Language, points));
            RefreshAllUi();
        }
    }

    public void SpawnCodexItem(string itemId, int qty)
    {
        if (_state.QolOnlyMode) return;
        EnsureAutoBackupBeforeMutation();
        if (_bridge.SpawnItem(itemId, qty, out string itemName))
        {
            ShowToast(Strings.Format("toast_spawn", _state.Language, itemName, qty));
            RefreshAllUi();
        }
    }

    public void CreateBackupNow()
    {
        if (_bridge.CreateOfflineBackup(out string str, out string path))
        {
            _cachedSaveString = str;
            _state = _state with
            {
                AutoBackupCompleted = true,
                LastBackupPath = path,
                IsCloudSaveActive = _bridge.IsCloudSlotActive
            };
            ShowToast(Strings.Get("toast_backup", _state.Language));
            RefreshAllUi();
        }
    }

    public void CopyBackupString()
    {
        if (string.IsNullOrEmpty(_cachedSaveString))
        {
            CreateBackupNow();
        }
        if (!string.IsNullOrEmpty(_cachedSaveString))
        {
            DisplayServer.ClipboardSet(_cachedSaveString);
            ShowToast(Strings.Get("toast_copied", _state.Language));
        }
    }

    public void TogglePersistPrefs()
    {
        _state = _state with { OptInPersist = !_state.OptInPersist };
        PrefsStore.SaveToFile(_prefsPath, _state);
        RefreshAllUi();
    }

    public void ToggleMiniHud()
    {
        _state = _state with { MiniHudVisible = !_state.MiniHudVisible };
        PersistPrefsIfEnabled();
        UpdateMiniHud();
        RefreshAllUi();
    }

    public void ToggleLanguage()
    {
        _state = StateReducer.ToggleLanguage(_state);
        PersistPrefsIfEnabled();
        RefreshAllUi();
    }

    public void CycleScale()
    {
        _state = StateReducer.CycleScale(_state);
        PersistPrefsIfEnabled();
        ApplyResponsiveLayout();
        RefreshAllUi();
    }

    private void ApplyPreset(PresetId preset)
    {
        if (preset != PresetId.PanicReset)
        {
            EnsureAutoBackupBeforeMutation();
        }
        _state = StateReducer.ApplyPreset(_state, preset);
        if (preset == PresetId.PanicReset)
        {
            _bridge.PanicResetAll(_state);
            ShowToast(Strings.Get("toast_reset", _state.Language));
        }
        else
        {
            _bridge.SyncModifiers(_state);
            _bridge.SyncTimeOfDay(_state.TimeOfDay);
            ShowToast(Strings.Get(preset == PresetId.QolOnly ? "toast_preset_qol" : "toast_preset_ares", _state.Language));
        }
        PersistPrefsIfEnabled();
        RefreshAllUi();
    }

    public void RebuildCurrentTab()
    {
        if (_tabBodyHost == null) return;
        _animatedControls.Clear();
        ClearChildren(_tabBodyHost);

        if (!_bridge.IsSaveLoaded)
        {
            var waitLbl = new Label
            {
                Text = Strings.Get("waiting_save", _state.Language),
                HorizontalAlignment = HorizontalAlignment.Center,
                VerticalAlignment = VerticalAlignment.Center,
                SizeFlagsVertical = Control.SizeFlags.ExpandFill,
                SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
            };
            waitLbl.AddThemeColorOverride("font_color", ChestTheme.InkGold);
            waitLbl.AddThemeFontSizeOverride("font_size", 18);
            _tabBodyHost.AddChild(waitLbl);
            return;
        }

        _tabBodyHost.AddChild(MasterChestTabs.BuildTabContent(_state.ActiveTab, this));
    }

    private void RefreshAllUi()
    {
        if (_chestShell == null) return;
        _titleRibbon?.QueueRedraw();
        RebuildTabBar();
        RebuildCurrentTab();
        RebuildFooterBar();
        UpdateMiniHud();
        _chestShell.QueueRedraw();
    }

    private void RebuildTabBar()
    {
        if (_tabBar == null) return;
        ClearChildren(_tabBar);
        var tabs = new[]
        {
            (ChestTab.CombatFlasks, "tab_combat"),
            (ChestTab.TimeMachine, "tab_time"),
            (ChestTab.Skills25, "tab_skills"),
            (ChestTab.CodexSpawner, "tab_codex"),
            (ChestTab.SaveCloud, "tab_save")
        };
        foreach (var (tab, key) in tabs)
        {
            bool act = _state.ActiveTab == tab;
            var btn = new Button
            {
                Text = Strings.Get(key, _state.Language),
                SizeFlagsHorizontal = Control.SizeFlags.ExpandFill
            };
            ChestTheme.StyleButton(
                btn,
                act ? ChestTheme.EmeraldBtn : ChestTheme.SlateBtn,
                act ? ChestTheme.EmeraldBtnHover : ChestTheme.SlateBtnHover,
                act ? ChestTheme.BorderEmerald : ChestTheme.BorderIron,
                ChestTheme.InkPrimary, 14, 9, 10, 8);
            ChestTab tVal = tab;
            btn.Pressed += () => SelectTab(tVal);
            _tabBar.AddChild(btn);
        }
    }

    private void RebuildFooterBar()
    {
        if (_footerBar == null) return;
        ClearChildren(_footerBar);

        var bQol = new Button { Text = Strings.Get("preset_qol", _state.Language) };
        ChestTheme.StyleButton(bQol, ChestTheme.EmeraldBtn, ChestTheme.EmeraldBtnHover, ChestTheme.BorderGold, ChestTheme.InkPrimary, 13, 8, 14, 7);
        bQol.Pressed += () => ApplyPreset(PresetId.QolOnly);

        var bAres = new Button { Text = Strings.Get("preset_ares", _state.Language) };
        ChestTheme.StyleButton(bAres, ChestTheme.CrimsonBtn, ChestTheme.CrimsonBtnHover, ChestTheme.BorderGold, ChestTheme.InkPrimary, 13, 8, 14, 7);
        bAres.Pressed += () => ApplyPreset(PresetId.GodOfAres);

        var bReset = new Button { Text = Strings.Get("preset_reset", _state.Language) };
        ChestTheme.StyleButton(bReset, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderIron, ChestTheme.InkPrimary, 13, 8, 14, 7);
        bReset.Pressed += () => ApplyPreset(PresetId.PanicReset);

        _footerBar.AddChild(bQol);
        _footerBar.AddChild(bAres);
        _footerBar.AddChild(bReset);

        var statusPanel = new PanelContainer { SizeFlagsHorizontal = Control.SizeFlags.ExpandFill };
        statusPanel.AddThemeStyleboxOverride("panel", ChestTheme.MakeBox(
            new Color(0.086f, 0.133f, 0.118f, 0.96f), ChestTheme.BorderEmerald, 8, 1, 12, 6));
        string backupText = Strings.Get(_state.AutoBackupCompleted ? "save_backup_ready" : "save_backup_wait", _state.Language);
        string cloudTag = _bridge.IsCloudSlotActive ? "Melvor Cloud" : (_state.Language == UiLanguage.Ru ? "Локальный слот" : "Local Slot");
        var statusLbl = new Label
        {
            Text = $"{backupText}  |  {cloudTag}  |  F1 / ESC",
            HorizontalAlignment = HorizontalAlignment.Center
        };
        statusLbl.AddThemeColorOverride("font_color", new Color(0.75f, 0.94f, 0.84f, 1f));
        statusLbl.AddThemeFontSizeOverride("font_size", 12);
        statusPanel.AddChild(statusLbl);
        _footerBar.AddChild(statusPanel);

        var bLang = new Button { Text = _state.Language == UiLanguage.Ru ? "RU" : "EN" };
        ChestTheme.StyleButton(bLang, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderGold, ChestTheme.InkGold, 13, 7, 10, 6);
        bLang.Pressed += ToggleLanguage;
        _footerBar.AddChild(bLang);

        var bScale = new Button { Text = $"{_state.ScalePercent}%" };
        ChestTheme.StyleButton(bScale, ChestTheme.SlateBtn, ChestTheme.SlateBtnHover, ChestTheme.BorderIron, ChestTheme.InkPrimary, 13, 7, 10, 6);
        bScale.Pressed += CycleScale;
        _footerBar.AddChild(bScale);
    }

    private void ApplyResponsiveLayout()
    {
        Vector2 vp = _tree.Root.GetVisibleRect().Size;
        int vw = Math.Max(640, (int)vp.X);
        int vh = Math.Max(480, (int)vp.Y);
        ChestRect rect = ScaleLayout.ComputeChestRect(vw, vh, _state.ScalePercent);

        if (_chestShell != null)
        {
            _chestShell.Size = new Vector2(ScaleLayout.BaseChestWidth, ScaleLayout.BaseChestHeight);
            _chestShell.Scale = new Vector2(rect.Scale, rect.Scale);
            _chestShell.Position = new Vector2(rect.X, rect.Y);
        }

        if (_miniHudPanel != null)
        {
            _miniHudPanel.Position = new Vector2(118f, 12f);
        }

        if (_toastPanel != null)
        {
            _toastPanel.Position = new Vector2((vw - 380f) * 0.5f, Math.Max(20f, vh - 76f));
        }

        _scalesChecked.Add($"{vw}x{vh}_{_state.ScalePercent}");
    }

    private void UpdateMiniHud()
    {
        if (_miniHudPanel == null || _miniHudLabel == null) return;
        bool show = _state.MiniHudVisible && _bridge.IsSaveLoaded && !_state.MenuOpen;
        _miniHudPanel.Visible = show;
        if (!show) return;

        var parts = new List<string> { Strings.Get("hud_prefix", _state.Language) };
        if (_state.GodMode) parts.Add(Strings.Get("hud_god", _state.Language));
        if (_state.OneHitKill) parts.Add(Strings.Get("hud_ohk", _state.Language));
        if (_state.XpMultiplier > 1) parts.Add($"XP x{_state.XpMultiplier}");
        if (_state.TickSpeedMultiplier > 1) parts.Add($"{_state.TickSpeedMultiplier}x");
        if (_state.QolOnlyMode) parts.Add(Strings.Get("hud_qol", _state.Language));
        if (parts.Count == 1) parts.Add("F1");
        _miniHudLabel.Text = string.Join(" · ", parts);
    }

    private void ShowToast(string message, bool isWarning = false)
    {
        _toast = new ToastNotice(message, 2.6, isWarning);
        if (_toastPanel != null && _toastLabel != null)
        {
            _toastLabel.Text = message;
            _toastPanel.Visible = true;
            ApplyResponsiveLayout();
        }
    }

    private void PersistPrefsIfEnabled()
    {
        if (_state.OptInPersist)
        {
            PrefsStore.SaveToFile(_prefsPath, _state);
        }
    }

    private static void ClearChildren(Node parent)
    {
        int count = parent.GetChildCount();
        for (int i = count - 1; i >= 0; i--)
        {
            Node ch = parent.GetChild(i);
            parent.RemoveChild(ch);
            ch.QueueFree();
        }
    }

    private void PollLocalQaCommandFile()
    {
        string cmdPath = Path.Combine(Path.GetTempPath(), "melvor2_mc_qa_cmd.txt");
        if (!File.Exists(cmdPath)) return;
        try
        {
            string raw = File.ReadAllText(cmdPath).Trim();
            File.Delete(cmdPath);
            if (string.IsNullOrEmpty(raw)) return;
            foreach (string line in raw.Split('\n', StringSplitOptions.RemoveEmptyEntries))
            {
                ExecuteQaCommand(line.Trim());
            }
            WriteQaStatusSnapshot();
        }
        catch (Exception ex)
        {
            StartupHook.LogDiag($"QA command error: {ex.Message}");
        }
    }

    private void ExecuteQaCommand(string cmd)
    {
        string[] parts = cmd.Split(' ', StringSplitOptions.RemoveEmptyEntries);
        if (parts.Length == 0) return;
        switch (parts[0].ToLowerInvariant())
        {
            case "open": SetMenuOpen(true); break;
            case "close": SetMenuOpen(false); break;
            case "tab" when parts.Length > 1 && int.TryParse(parts[1], out int ti): SelectTab((ChestTab)Math.Clamp(ti, 0, 4)); break;
            case "lang" when parts.Length > 1:
                _state = _state with { Language = parts[1].Equals("en", StringComparison.OrdinalIgnoreCase) ? UiLanguage.En : UiLanguage.Ru };
                RefreshAllUi();
                break;
            case "scale" when parts.Length > 1 && int.TryParse(parts[1], out int sc):
                _state = _state with { ScalePercent = ScaleLayout.NormalizeScale(sc) };
                ApplyResponsiveLayout();
                RefreshAllUi();
                break;
            case "preset" when parts.Length > 1:
                PresetId pid = parts[1].ToLowerInvariant() switch
                {
                    "qol" => PresetId.QolOnly,
                    "ares" => PresetId.GodOfAres,
                    _ => PresetId.PanicReset
                };
                ApplyPreset(pid);
                break;
            case "god": ToggleGodMode(); break;
            case "ohk": ToggleOneHit(); break;
            case "speed" when parts.Length > 1 && int.TryParse(parts[1], out int sp): SetSpeed(sp); break;
            case "tod" when parts.Length > 1 && Enum.TryParse<TimeOfDayPreset>(parts[1], true, out var tp): SetTimeOfDay(tp); break;
            case "offline" when parts.Length > 1 && double.TryParse(parts[1], out double hrs): JumpOffline(hrs); break;
            case "gp" when parts.Length > 1 && long.TryParse(parts[1], out long gp): GrantCurrency("GoldPieces", gp, $"+{gp} GP"); break;
            case "slayer" when parts.Length > 1 && long.TryParse(parts[1], out long sc2): GrantCurrency("SlayerCoins", sc2, $"+{sc2} Slayer"); break;
            case "prayer" when parts.Length > 1 && long.TryParse(parts[1], out long pp): GrantCurrency("PrayerPoints", pp, $"+{pp} Prayer"); break;
            case "slots" when parts.Length > 1 && int.TryParse(parts[1], out int sl): AddBankSlots(sl); break;
            case "spawn" when parts.Length > 2 && int.TryParse(parts[2], out int sq): SpawnCodexItem(parts[1], sq); break;
            case "all99": MaxAllSkills(); break;
            case "skill" when parts.Length > 2 && int.TryParse(parts[2], out int lv):
                _bridge.SetSkillLevel(parts[1], lv, out _);
                RefreshAllUi();
                break;
            case "search":
                SearchQuery = parts.Length > 1 ? string.Join(' ', parts.Skip(1)) : string.Empty;
                RebuildCurrentTab();
                break;
            case "backup": CreateBackupNow(); break;
            case "export_save" when parts.Length > 1:
                if (_bridge.CreateOfflineBackup(out string sStr, out _))
                {
                    File.WriteAllText(parts[1], sStr);
                }
                break;
            case "resize" when parts.Length > 2 && int.TryParse(parts[1], out int rw) && int.TryParse(parts[2], out int rh):
                DisplayServer.WindowSetFlag(DisplayServer.WindowFlags.Borderless, false);
                DisplayServer.WindowSetMode(DisplayServer.WindowMode.Windowed);
                DisplayServer.WindowSetSize(new Vector2I(rw, rh));
                DisplayServer.WindowSetPosition(new Vector2I(40, 40));
                _state = _state with { ScalePercent = ScaleLayout.ComputeRecommendedScale(rw, rh) };
                ApplyResponsiveLayout();
                Callable.From(() =>
                {
                    ApplyResponsiveLayout();
                    RefreshAllUi();
                    WritePerfReport();
                }).CallDeferred();
                break;
            case "perf": WritePerfReport(); break;
        }
    }

    private void WritePerfReport()
    {
        Vector2 vp = _tree.Root.GetVisibleRect().Size;
        ChestRect rect = ScaleLayout.ComputeChestRect((int)vp.X, (int)vp.Y, _state.ScalePercent);
        double fp = ScaleLayout.ComputeFootprintPercent((int)vp.X, (int)vp.Y, rect);
        var scales = _scalesChecked.Count > 0 ? _scalesChecked.ToList() : new List<string> { "1920x1080_100" };
        string json = _perf.ToJsonReport(7.8, fp, scales);
        File.WriteAllText(Path.Combine(Path.GetTempPath(), "melvor2_mc_perf.json"), json);
    }

    private void WriteQaStatusSnapshot()
    {
        var (used, max) = _bridge.GetBankSlotCounts();
        var (pHp, eName, eHp) = _bridge.GetCombatStatus();
        var status = new
        {
            menu_open = _state.MenuOpen,
            tab = _state.ActiveTab.ToString(),
            lang = _state.Language.ToString(),
            scale = _state.ScalePercent,
            save_loaded = _bridge.IsSaveLoaded,
            character = _bridge.CharacterName,
            gp = _bridge.GetCurrencyBalance("GoldPieces"),
            slayer = _bridge.GetCurrencyBalance("SlayerCoins"),
            prayer = _bridge.GetCurrencyBalance("PrayerPoints"),
            bank_used = used,
            bank_max = max,
            codex_count = _bridge.CodexEntries.Count,
            skills_count = _bridge.GetSkillSnapshots().Count,
            god_mode = _state.GodMode,
            one_hit = _state.OneHitKill,
            xp_mult = _state.XpMultiplier,
            tick_speed = _state.TickSpeedMultiplier,
            qol_only = _state.QolOnlyMode,
            backup_done = _state.AutoBackupCompleted,
            backup_path = _state.LastBackupPath,
            is_cloud = _bridge.IsCloudSlotActive,
            player_hp = pHp,
            enemy = eName,
            enemy_hp = eHp,
            disabled_features = _safeGuard.DisabledFeatures.Keys.ToArray(),
            avg_tick_ms = _perf.AvgTickMs,
            avg_paint_ms = _perf.AvgPaintMs,
            fps_drop_pct = _perf.FpsDropPercent
        };
        File.WriteAllText(
            Path.Combine(Path.GetTempPath(), "melvor2_mc_qa_status.json"),
            JsonSerializer.Serialize(status, new JsonSerializerOptions { WriteIndented = true }));
        WritePerfReport();
    }
}
