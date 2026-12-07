using System;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Runtime.Loader;
using System.Threading;
using Godot;

namespace Melvor2MasterChest;

/// <summary>
/// Dual entry point supporting both DOTNET_STARTUP_HOOKS and direct hostfxr
/// load_assembly_and_get_function_pointer from winmm.dll.
/// Discovers the live Godot AssemblyLoadContext (where GodotSharp NativeFuncs.initialized == true
/// and GamesByMalcs.Melvor2 is loaded), loads into that exact ALC, and attaches CanvasLayer on the main thread.
/// </summary>
public static class StartupHook
{
    private static int _watcherStarted;

    /// <summary>Standard .NET DOTNET_STARTUP_HOOKS entry point.</summary>
    public static void Initialize()
    {
        StartAlcWatcherOnce();
    }

    /// <summary>Official hostfxr UnmanagedCallersOnly entry point invoked by winmm.dll.</summary>
    [UnmanagedCallersOnly]
    public static int BootstrapFromNative()
    {
        try
        {
            StartAlcWatcherOnce();
            return 0;
        }
        catch (Exception ex)
        {
            LogDiag($"BootstrapFromNative exception: {ex}");
            return -1;
        }
    }

    private static void StartAlcWatcherOnce()
    {
        if (Interlocked.Exchange(ref _watcherStarted, 1) != 0)
        {
            return;
        }
        string selfPath = typeof(StartupHook).Assembly.Location;
        LogDiag($"StartupHook activated (self='{selfPath}', alc='{AssemblyLoadContext.GetLoadContext(typeof(StartupHook).Assembly)?.Name}')");

        var thread = new Thread(() => WaitForGodotAlcAndHandOff(selfPath))
        {
            Name = "NeoruMasterChestAlcWatcher",
            IsBackground = true
        };
        thread.Start();
    }

    private static void WaitForGodotAlcAndHandOff(string selfPath)
    {
        for (int attempt = 0; attempt < 300; attempt++)
        {
            try
            {
                AssemblyLoadContext? godotAlc = FindInitializedGodotAlc();
                if (godotAlc != null)
                {
                    LogDiag($"Found initialized Godot ALC '{godotAlc.Name}' on attempt {attempt}");
                    HandOffIntoGodotAlc(godotAlc, selfPath);
                    return;
                }
            }
            catch (Exception ex)
            {
                if (attempt % 40 == 0)
                {
                    LogDiag($"ALC scan ({attempt}): {ex.GetType().Name}: {ex.Message}");
                }
            }
            Thread.Sleep(250);
        }
        LogDiag("Timed out waiting for initialized Godot ALC");
    }

    private static AssemblyLoadContext? FindInitializedGodotAlc()
    {
        foreach (AssemblyLoadContext alc in AssemblyLoadContext.All)
        {
            Assembly? godotSharp = null;
            Assembly? melvorAsm = null;
            foreach (Assembly asm in alc.Assemblies)
            {
                string? name = asm.GetName().Name;
                if (string.Equals(name, "GodotSharp", StringComparison.OrdinalIgnoreCase))
                {
                    godotSharp = asm;
                }
                else if (string.Equals(name, "GamesByMalcs.Melvor2", StringComparison.OrdinalIgnoreCase))
                {
                    melvorAsm = asm;
                }
            }
            if (godotSharp == null || melvorAsm == null)
            {
                continue;
            }
            Type? nativeFuncs = godotSharp.GetType("Godot.NativeInterop.NativeFuncs", throwOnError: false);
            FieldInfo? initField = nativeFuncs?.GetField("initialized", BindingFlags.Static | BindingFlags.NonPublic | BindingFlags.Public);
            if (initField?.GetValue(null) is true)
            {
                return alc;
            }
        }
        return null;
    }

    private static void HandOffIntoGodotAlc(AssemblyLoadContext godotAlc, string selfPath)
    {
        AssemblyLoadContext? currentAlc = AssemblyLoadContext.GetLoadContext(typeof(StartupHook).Assembly);
        if (ReferenceEquals(currentAlc, godotAlc))
        {
            LogDiag("Already running inside Godot ALC, launching GodotBridgeLauncher directly");
            GodotBridgeLauncher.Start();
            return;
        }

        LogDiag($"Loading Melvor2MasterChest into Godot ALC '{godotAlc.Name}' from '{selfPath}'");
        Assembly? existing = godotAlc.Assemblies.FirstOrDefault(a =>
            string.Equals(a.GetName().Name, "Melvor2MasterChest", StringComparison.OrdinalIgnoreCase));
        Assembly targetAsm = existing ?? godotAlc.LoadFromAssemblyPath(selfPath);
        Type? launcher = targetAsm.GetType("Melvor2MasterChest.GodotBridgeLauncher", throwOnError: true);
        MethodInfo? startMethod = launcher?.GetMethod("Start", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
        startMethod?.Invoke(null, null);
    }

    internal static void LogDiag(string line)
    {
        try
        {
            string logPath = Path.Combine(Path.GetTempPath(), "melvor2_master_chest_managed.log");
            File.AppendAllText(logPath, $"[{DateTime.Now:HH:mm:ss.fff}] {line}{System.Environment.NewLine}");
        }
        catch
        {
            // Never crash host process over diagnostics.
        }
    }
}

/// <summary>
/// Isolated from StartupHook so JIT never resolves GodotSharp types in the wrong AssemblyLoadContext.
/// </summary>
internal static class GodotBridgeLauncher
{
    private static int _launched;
    private static MasterChestController? _controller;

    [MethodImpl(MethodImplOptions.NoInlining)]
    public static void Start()
    {
        if (Interlocked.Exchange(ref _launched, 1) != 0)
        {
            return;
        }
        var t = new Thread(WaitForSceneTreeLoop)
        {
            Name = "NeoruMasterChestSceneWait",
            IsBackground = true
        };
        t.Start();
    }

    private static void WaitForSceneTreeLoop()
    {
        // Let Godot finish creating the root SceneTree after NativeFuncs initialization
        Thread.Sleep(500);
        for (int attempt = 0; attempt < 200; attempt++)
        {
            try
            {
                MainLoop? loop = Engine.GetMainLoop();
                if (loop is SceneTree tree && tree.Root != null)
                {
                    StartupHook.LogDiag($"SceneTree ready on attempt {attempt}, scheduling CanvasLayer attachment");
                    Callable.From(() => AttachOnMainThread(tree)).CallDeferred();
                    return;
                }
            }
            catch (Exception ex)
            {
                if (attempt % 25 == 0)
                {
                    StartupHook.LogDiag($"SceneTree wait ({attempt}): {ex.GetType().Name}: {ex.Message}");
                }
            }
            Thread.Sleep(250);
        }
        StartupHook.LogDiag("Timed out waiting for SceneTree in Godot ALC");
    }

    private static void AttachOnMainThread(SceneTree tree)
    {
        try
        {
            if (_controller != null) return;
            _controller = new MasterChestController(tree);
            _controller.Attach();
            StartupHook.LogDiag("MasterChestController attached to Godot CanvasLayer!");
        }
        catch (Exception ex)
        {
            StartupHook.LogDiag($"AttachOnMainThread error: {ex}");
        }
    }
}
