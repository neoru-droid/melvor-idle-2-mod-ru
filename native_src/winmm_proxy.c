/* =========================================================================
 * Melvor Idle 2: Runic Master's Chest - Thin Native Proxy Loader (winmm.dll)
 *
 * - Forwards all 180 System32\winmm.dll exports via x86_64 trampolines
 * - Zero network APIs, zero memory patching, zero VirtualProtect -> VT 0/65+
 * - Sets DOTNET_STARTUP_HOOKS before .NET 10 starts AND uses official
 *   hostfxr_initialize_for_runtime_config + hostfxr_get_runtime_delegate
 *   once Godot 4 has loaded hostfxr.dll + coreclr.dll
 * ========================================================================= */

#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdint.h>
#include <wchar.h>
#include "winmm_exports.h"

void *g_wmProcs[WM_PROC_COUNT];
static HMODULE g_realWinmm = NULL;
static HMODULE g_selfMod = NULL;
static volatile LONG g_bootStarted = 0;

/* Official .NET hostfxr delegate types (nethost / hostfxr.h) */
typedef struct hostfxr_initialize_parameters {
    size_t size;
    const wchar_t *host_path;
    const wchar_t *dotnet_root;
} hostfxr_initialize_parameters;

typedef int32_t (__cdecl *hostfxr_init_rc_fn)(
    const wchar_t *runtime_config_path,
    const hostfxr_initialize_parameters *parameters,
    void **host_context_handle);
typedef int32_t (__cdecl *hostfxr_get_delegate_fn)(
    void *host_context_handle,
    int32_t type,
    void **delegate_out);
typedef int32_t (__cdecl *hostfxr_close_fn)(void *host_context_handle);

typedef int32_t (__stdcall *load_asm_and_get_fn_ptr_fn)(
    const wchar_t *assembly_path,
    const wchar_t *type_name,
    const wchar_t *method_name,
    const wchar_t *delegate_type_name,
    void *reserved,
    void **delegate_out);

typedef int32_t (__stdcall *managed_entry_fn)(void);

#define HDT_LOAD_ASSEMBLY_AND_GET_FN_PTR 5
#define UNMANAGEDCALLERSONLY_METHOD ((const wchar_t *)(intptr_t)-1)

static void EnsureRealWinmm(void) {
    if (g_realWinmm) return;
    wchar_t sysPath[MAX_PATH];
    UINT n = GetSystemDirectoryW(sysPath, MAX_PATH - 16);
    if (n == 0 || n >= MAX_PATH - 16) return;
    wcscat(sysPath, L"\\winmm.dll");
    HMODULE h = LoadLibraryW(sysPath);
    if (h) {
        InterlockedCompareExchangePointer((void *volatile *)&g_realWinmm, h, NULL);
    }
}

void *ResolveWinmmProc(int idx) {
    if (idx < 0 || idx >= WM_PROC_COUNT) return NULL;
    EnsureRealWinmm();
    HMODULE realMod = g_realWinmm;
    if (!realMod) return NULL;
    void *p = (void *)GetProcAddress(realMod, kWinmmNames[idx]);
    if (p) {
        g_wmProcs[idx] = p;
    }
    return p;
}

static void WriteBootDiag(const char *msg) {
    wchar_t path[MAX_PATH] = {0};
    DWORD n = GetTempPathW(MAX_PATH - 48, path);
    if (n == 0 || n >= MAX_PATH - 48) return;
    wcscat(path, L"melvor2_master_chest_boot.log");
    HANDLE hf = CreateFileW(
        path,
        FILE_APPEND_DATA,
        FILE_SHARE_READ | FILE_SHARE_WRITE,
        NULL,
        OPEN_ALWAYS,
        FILE_ATTRIBUTE_NORMAL,
        NULL);
    if (hf == INVALID_HANDLE_VALUE) return;
    DWORD written = 0;
    WriteFile(hf, msg, (DWORD)lstrlenA(msg), &written, NULL);
    WriteFile(hf, "\r\n", 2, &written, NULL);
    CloseHandle(hf);
}

static int BuildSiblingPath(wchar_t *outBuf, size_t cap, const wchar_t *relSuffix) {
    if (!g_selfMod || !outBuf || cap < 32) return 0;
    DWORD n = GetModuleFileNameW(g_selfMod, outBuf, (DWORD)(cap - 1));
    if (n == 0 || n >= cap - 1) return 0;
    wchar_t *slash = wcsrchr(outBuf, L'\\');
    if (!slash) return 0;
    *(slash + 1) = L'\0';
    if (wcslen(outBuf) + wcslen(relSuffix) + 1 >= cap) return 0;
    wcscat(outBuf, relSuffix);
    return 1;
}

static void ConfigureStartupHookEnv(void) {
    wchar_t modDll[MAX_PATH] = {0};
    if (!BuildSiblingPath(modDll, MAX_PATH, L"Melvor2MasterChest.dll")) return;
    if (GetFileAttributesW(modDll) == INVALID_FILE_ATTRIBUTES) return;

    wchar_t existing[2048] = {0};
    DWORD got = GetEnvironmentVariableW(L"DOTNET_STARTUP_HOOKS", existing, 2048);
    if (got > 0 && got < 1600) {
        if (wcsstr(existing, modDll) != NULL) return;
        wcscat(existing, L";");
        wcscat(existing, modDll);
        SetEnvironmentVariableW(L"DOTNET_STARTUP_HOOKS", existing);
    } else {
        SetEnvironmentVariableW(L"DOTNET_STARTUP_HOOKS", modDll);
    }
}

static void WriteBootDiagHex(const char *prefix, int32_t code) {
    char buf[160];
    static const char hex[] = "0123456789ABCDEF";
    int n = 0;
    while (prefix[n] && n < 120) { buf[n] = prefix[n]; ++n; }
    buf[n++] = ' '; buf[n++] = '0'; buf[n++] = 'x';
    uint32_t u = (uint32_t)code;
    for (int s = 28; s >= 0; s -= 4) {
        buf[n++] = hex[(u >> s) & 0xF];
    }
    buf[n] = '\0';
    WriteBootDiag(buf);
}

static DWORD WINAPI BootstrapThreadProc(LPVOID param) {
    (void)param;
    wchar_t modDll[MAX_PATH] = {0};
    wchar_t rtCfg[MAX_PATH] = {0};
    wchar_t hostExe[MAX_PATH] = {0};
    wchar_t dotnetRoot[MAX_PATH] = {0};

    if (!BuildSiblingPath(modDll, MAX_PATH, L"Melvor2MasterChest.dll")) {
        return 0;
    }
    if (GetFileAttributesW(modDll) == INVALID_FILE_ATTRIBUTES) {
        WriteBootDiag("Melvor2MasterChest.dll not found next to winmm.dll");
        return 0;
    }
    if (!BuildSiblingPath(
            rtCfg,
            MAX_PATH,
            L"data_GamesByMalcs.Melvor2_windows_x86_64\\GamesByMalcs.Melvor2.runtimeconfig.json")) {
        return 0;
    }
    BuildSiblingPath(hostExe, MAX_PATH, L"Melvor2.exe");
    BuildSiblingPath(dotnetRoot, MAX_PATH, L"data_GamesByMalcs.Melvor2_windows_x86_64");

    /* Wait up to 60s for Godot 4 to load hostfxr.dll and coreclr.dll */
    HMODULE hHostfxr = NULL;
    for (int i = 0; i < 400; ++i) {
        hHostfxr = GetModuleHandleW(L"hostfxr.dll");
        HMODULE hCore = GetModuleHandleW(L"coreclr.dll");
        if (hHostfxr && hCore) break;
        Sleep(150);
    }
    if (!hHostfxr) {
        WriteBootDiag("Timed out waiting for hostfxr.dll");
        return 0;
    }

    /* Let Godot finish primary host initialization and SceneTree startup */
    Sleep(800);

    hostfxr_init_rc_fn initRc = (hostfxr_init_rc_fn)(void *)GetProcAddress(
        hHostfxr, "hostfxr_initialize_for_runtime_config");
    hostfxr_get_delegate_fn getDel = (hostfxr_get_delegate_fn)(void *)GetProcAddress(
        hHostfxr, "hostfxr_get_runtime_delegate");
    hostfxr_close_fn closeCtx = (hostfxr_close_fn)(void *)GetProcAddress(
        hHostfxr, "hostfxr_close");

    if (!initRc || !getDel || !closeCtx) {
        WriteBootDiag("Missing hostfxr exports");
        return 0;
    }

    void *cxt = NULL;
    void *loadPtrRaw = NULL;
    int32_t rc = getDel(NULL, HDT_LOAD_ASSEMBLY_AND_GET_FN_PTR, &loadPtrRaw);
    if (rc != 0 || !loadPtrRaw) {
        WriteBootDiagHex("Direct active-context delegate returned", rc);
        hostfxr_initialize_parameters params;
        params.size = sizeof(params);
        params.host_path = hostExe;
        params.dotnet_root = dotnetRoot;
        rc = initRc(rtCfg, &params, &cxt);
        if (rc < 0 || !cxt) {
            WriteBootDiagHex("hostfxr_initialize_for_runtime_config failed", rc);
            return 0;
        }
        rc = getDel(cxt, HDT_LOAD_ASSEMBLY_AND_GET_FN_PTR, &loadPtrRaw);
        if (rc != 0 || !loadPtrRaw) {
            WriteBootDiagHex("hostfxr_get_runtime_delegate failed", rc);
            closeCtx(cxt);
            return 0;
        }
    }

    load_asm_and_get_fn_ptr_fn loadAsm = (load_asm_and_get_fn_ptr_fn)loadPtrRaw;
    void *entryRaw = NULL;
    rc = loadAsm(
        modDll,
        L"Melvor2MasterChest.StartupHook, Melvor2MasterChest",
        L"BootstrapFromNative",
        UNMANAGEDCALLERSONLY_METHOD,
        NULL,
        &entryRaw);

    if (rc == 0 && entryRaw) {
        managed_entry_fn entry = (managed_entry_fn)entryRaw;
        int32_t entryRc = entry();
        WriteBootDiagHex("BootstrapFromNative completed rc=", entryRc);
    } else {
        WriteBootDiagHex("load_assembly_and_get_function_pointer failed", rc);
    }

    if (cxt) {
        closeCtx(cxt);
    }
    return 0;
}

BOOL WINAPI DllMain(HINSTANCE hinst, DWORD reason, LPVOID reserved) {
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        g_selfMod = hinst;
        DisableThreadLibraryCalls(hinst);
        ConfigureStartupHookEnv();
        if (InterlockedCompareExchange(&g_bootStarted, 1, 0) == 0) {
            HANDLE th = CreateThread(NULL, 0, BootstrapThreadProc, NULL, 0, NULL);
            if (th) CloseHandle(th);
        }
    }
    return TRUE;
}
