#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include <cstdint>
#include <cwctype>
#include <string>

#include "ui_scaler.h"
#include "dbghelp_names.inc"

extern "C" {
    // Exported symbol table read by src/dbghelp_thunks.asm
    FARPROC g_dbghelpProcs[kDbgHelpExportCount] = {};
    FARPROC ResolveDbgHelpProc(size_t index);
}

namespace {

INIT_ONCE g_initOnce = INIT_ONCE_STATIC_INIT;
HMODULE g_realDbgHelp = nullptr;

BOOL CALLBACK LoadRealDbgHelp(PINIT_ONCE, PVOID, PVOID*) {
    wchar_t sysDir[MAX_PATH] = {};
    UINT len = GetSystemDirectoryW(sysDir, MAX_PATH);
    if (len == 0 || len >= MAX_PATH - 16) {
        return FALSE;
    }
    std::wstring path(sysDir, len);
    if (!path.empty() && path.back() != L'\\') {
        path.push_back(L'\\');
    }
    path += L"dbghelp.dll";

    g_realDbgHelp = LoadLibraryW(path.c_str());
    return g_realDbgHelp != nullptr ? TRUE : FALSE;
}

bool IsTargetStarboundProcess() {
    wchar_t exePath[MAX_PATH] = {};
    DWORD len = GetModuleFileNameW(nullptr, exePath, MAX_PATH);
    if (len == 0 || len >= MAX_PATH) {
        return false;
    }
    std::wstring name(exePath, len);
    size_t slash = name.find_last_of(L"\\/");
    if (slash != std::wstring::npos) {
        name = name.substr(slash + 1);
    }
    for (wchar_t& ch : name) {
        ch = static_cast<wchar_t>(std::towlower(ch));
    }
    return name == L"starbound.exe";
}

} // namespace

extern "C" FARPROC ResolveDbgHelpProc(size_t index) {
    if (index >= kDbgHelpExportCount) {
        return nullptr;
    }
    InitOnceExecuteOnce(&g_initOnce, LoadRealDbgHelp, nullptr, nullptr);
    if (!g_realDbgHelp) {
        return nullptr;
    }
    FARPROC proc = GetProcAddress(g_realDbgHelp, kDbgHelpExportNames[index]);
    if (proc) {
        InterlockedExchangePointer(reinterpret_cast<PVOID volatile*>(&g_dbghelpProcs[index]),
                                   reinterpret_cast<PVOID>(proc));
    }
    return proc;
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        if (IsTargetStarboundProcess()) {
            uiscaler::Initialize();
        }
    } else if (reason == DLL_PROCESS_DETACH) {
        uiscaler::Shutdown();
    }
    return TRUE;
}
