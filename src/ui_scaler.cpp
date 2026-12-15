#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include <algorithm>
#include <cmath>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>

#include "starbound_offsets.h"
#include "ui_scaler.h"

namespace uiscaler {

namespace {

// Game function pointer typedefs (x64 fastcall / __thiscall are identical on Windows x64)
using FnCinematicRender        = void(__fastcall*)(void* cinematic);
using FnGuiTextPainter         = void**(__fastcall*)(void* guiCtx);
using FnGuiWindowWidth         = uint32_t(__fastcall*)(void* guiCtx);
using FnGuiWindowHeight        = uint32_t(__fastcall*)(void* guiCtx);
using FnGuiResetScissorRect    = void(__fastcall*)(void* guiCtx);
using FnGuiDrawQuad            = void(__fastcall*)(void* guiCtx, sb::Box2F* box, sb::Vec4B* color);
using FnGuiSetFontColor        = void(__fastcall*)(void* guiCtx, sb::Vec4B* color);
using FnGuiSetFontMode         = void(__fastcall*)(void* guiCtx, int mode);
using FnGuiSetFontDirectives   = void(__fastcall*)(void* guiCtx, sb::StarString* directives);
using FnGuiSetDefaultLineSpace = void(__fastcall*)(void* guiCtx);
using FnGuiRenderText          = sb::Box2F*(__fastcall*)(void* guiCtx, sb::Box2F* outBox, sb::StarString* text, sb::TextPositioning* pos);
using FnGuiDetermineTextSize   = sb::Box2F*(__fastcall*)(void* guiCtx, sb::Box2F* outBox, sb::StarString* text, sb::TextPositioning* pos);
using FnTextPainterSetFontSize = void(__fastcall*)(void* textPainter, uint32_t fontSize);
using FnStringDefaultCtor      = sb::StarString*(__fastcall*)(sb::StarString* self);
using FnStringClear            = void(__fastcall*)(sb::StarString* self);
using FnStringAppendCStr       = void(__fastcall*)(sb::StarString* self, const char* str);

// Resolved runtime addresses
uintptr_t g_base = 0;
uint8_t*  g_relayPage = nullptr;
size_t    g_relayOffset = 0;
bool      g_hooksInstalled = false;
bool      g_runtimeInitialized = false;

FnCinematicRender        g_fnCinematicRender = nullptr;
FnGuiTextPainter         g_fnGuiTextPainter = nullptr;
FnGuiWindowWidth         g_fnGuiWindowWidth = nullptr;
FnGuiWindowHeight        g_fnGuiWindowHeight = nullptr;
FnGuiResetScissorRect    g_fnGuiResetScissorRect = nullptr;
FnGuiDrawQuad            g_fnGuiDrawQuad = nullptr;
FnGuiSetFontColor        g_fnGuiSetFontColor = nullptr;
FnGuiSetFontMode         g_fnGuiSetFontMode = nullptr;
FnGuiSetFontDirectives   g_fnGuiSetFontDirectives = nullptr;
FnGuiSetDefaultLineSpace g_fnGuiSetDefaultLineSpace = nullptr;
FnGuiRenderText          g_fnGuiRenderText = nullptr;
FnGuiDetermineTextSize   g_fnGuiDetermineTextSize = nullptr;
FnTextPainterSetFontSize g_fnTextPainterSetFontSize = nullptr;
FnStringDefaultCtor      g_fnStringDefaultCtor = nullptr;
FnStringClear            g_fnStringClear = nullptr;
FnStringAppendCStr       g_fnStringAppendCStr = nullptr;

// Configurable settings (persisted in ui_scaler.ini)
int   g_uiScale = 0;                 // 0 = Auto (game default), 1..4 = manual integer scale
int   g_minUiScale = 1;
int   g_maxUiScale = 4;
float g_fontScale = 1.0f;            // 0.40 .. 2.50 independent font multiplier
float g_minFontScale = 0.40f;
float g_maxFontScale = 2.50f;
float g_fontStep = 0.05f;
bool  g_scaleSpeechBubbles = false;
bool  g_showToast = true;
bool  g_requireCtrl = true;

// Default hotkeys (virtual key codes)
int   g_vkUiDec     = VK_F7;         // Ctrl+F7
int   g_vkUiInc     = VK_F8;         // Ctrl+F8
int   g_vkFontDec   = VK_F9;         // Ctrl+F9
int   g_vkFontInc   = VK_F10;        // Ctrl+F10
int   g_vkReset     = VK_F6;         // Ctrl+F6
int   g_vkReloadIni = VK_F5;         // Ctrl+F5

// Runtime state
void*     g_guiContext = nullptr;
int       g_lastAutoScale = 2;
bool      g_inToastRender = false;
ULONGLONG g_toastStartMs = 0;
ULONGLONG g_toastDurationMs = 2800;
char      g_toastText[256] = {};
bool      g_toastDirty = false;

// Reusable Star::String instances allocated by Starbound's own allocator
sb::StarString g_starToastStr = {};
sb::StarString g_starEmptyStr = {};
bool           g_starStringsReady = false;

// Edge-detection state for hotkeys
bool g_prevUiDec = false;
bool g_prevUiInc = false;
bool g_prevFontDec = false;
bool g_prevFontInc = false;
bool g_prevReset = false;
bool g_prevReload = false;

std::wstring g_iniPath;
std::wstring g_logPath;

void LogLine(const char* fmt, ...) {
    if (g_logPath.empty()) return;
    FILE* f = nullptr;
    if (_wfopen_s(&f, g_logPath.c_str(), L"a") != 0 || !f) return;

    SYSTEMTIME st{};
    GetLocalTime(&st);
    std::fprintf(f, "[%02u:%02u:%02u.%03u] ", st.wHour, st.wMinute, st.wSecond, st.wMilliseconds);

    va_list args;
    va_start(args, fmt);
    std::vfprintf(f, fmt, args);
    va_end(args);

    std::fputc('\n', f);
    std::fclose(f);
}

std::wstring GetExeDirectory() {
    wchar_t buf[MAX_PATH] = {};
    DWORD len = GetModuleFileNameW(nullptr, buf, MAX_PATH);
    if (len == 0 || len >= MAX_PATH) return L".";
    std::wstring path(buf, len);
    size_t pos = path.find_last_of(L"\\/");
    return (pos != std::wstring::npos) ? path.substr(0, pos) : L".";
}

float ClampFloat(float v, float lo, float hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

float RoundToStep(float v, float step) {
    if (step <= 0.001f) return v;
    return std::round(v / step) * step;
}

void WriteIniFile() {
    if (g_iniPath.empty()) return;
    FILE* f = nullptr;
    if (_wfopen_s(&f, g_iniPath.c_str(), L"w") != 0 || !f) return;

    std::fprintf(f,
        "; Starbound UI & Font Scaler (Vanilla 1.4.4 win64)\n"
        "; Alteracoes feitas pelos atalhos sao salvas automaticamente aqui.\n"
        "; Voce tambem pode editar este arquivo e apertar Ctrl+F5 dentro do jogo para recarregar.\n"
        "\n"
        "[Settings]\n"
        "; uiScale: 0 = Auto (padrao do jogo), ou inteiro manual (1, 2, 3, 4)\n"
        "uiScale=%d\n"
        "; fontScale: multiplicador independente das fontes da UI (ex.: 0.80 = 80%%, 1.00 = padrao, 1.25 = 125%%)\n"
        "fontScale=%.2f\n"
        "; fontStep: incremento/decremento ao apertar os atalhos de fonte\n"
        "fontStep=%.2f\n"
        "; scaleSpeechBubbles: 1 para aplicar fontScale tambem nos baloes de fala no mundo, 0 para manter padrao\n"
        "scaleSpeechBubbles=%d\n"
        "; showToast: 1 para exibir aviso na tela ao ajustar escalas, 0 para ocultar\n"
        "showToast=%d\n"
        "\n"
        "[Hotkeys]\n"
        "; requireCtrl: 1 exige segurar Ctrl junto da tecla de atalho\n"
        "requireCtrl=%d\n"
        "; Codigos Virtual-Key do Windows (padrao: F5=116, F6=117, F7=118, F8=119, F9=120, F10=121)\n"
        "vkUiDecrease=%d\n"
        "vkUiIncrease=%d\n"
        "vkFontDecrease=%d\n"
        "vkFontIncrease=%d\n"
        "vkReset=%d\n"
        "vkReloadIni=%d\n",
        g_uiScale,
        g_fontScale,
        g_fontStep,
        g_scaleSpeechBubbles ? 1 : 0,
        g_showToast ? 1 : 0,
        g_requireCtrl ? 1 : 0,
        g_vkUiDec,
        g_vkUiInc,
        g_vkFontDec,
        g_vkFontInc,
        g_vkReset,
        g_vkReloadIni
    );
    std::fclose(f);
}

void LoadIniFile() {
    if (g_iniPath.empty()) return;

    DWORD attrs = GetFileAttributesW(g_iniPath.c_str());
    if (attrs == INVALID_FILE_ATTRIBUTES) {
        WriteIniFile();
        LogLine("Created default config file.");
        return;
    }

    auto readInt = [](const wchar_t* sec, const wchar_t* key, int defVal) -> int {
        return static_cast<int>(GetPrivateProfileIntW(sec, key, defVal, g_iniPath.c_str()));
    };
    auto readFloat = [](const wchar_t* sec, const wchar_t* key, float defVal) -> float {
        wchar_t buf[64] = {};
        GetPrivateProfileStringW(sec, key, L"", buf, 64, g_iniPath.c_str());
        if (buf[0] == L'\0') return defVal;
        wchar_t* end = nullptr;
        float val = std::wcstof(buf, &end);
        return (end != buf) ? val : defVal;
    };

    g_uiScale = readInt(L"Settings", L"uiScale", 0);
    if (g_uiScale < 0) g_uiScale = 0;
    if (g_uiScale > g_maxUiScale) g_uiScale = g_maxUiScale;

    g_fontStep = ClampFloat(readFloat(L"Settings", L"fontStep", 0.05f), 0.01f, 0.50f);
    g_fontScale = ClampFloat(readFloat(L"Settings", L"fontScale", 1.00f), g_minFontScale, g_maxFontScale);
    g_scaleSpeechBubbles = readInt(L"Settings", L"scaleSpeechBubbles", 0) != 0;
    g_showToast = readInt(L"Settings", L"showToast", 1) != 0;

    g_requireCtrl = readInt(L"Hotkeys", L"requireCtrl", 1) != 0;
    g_vkUiDec     = readInt(L"Hotkeys", L"vkUiDecrease", VK_F7);
    g_vkUiInc     = readInt(L"Hotkeys", L"vkUiIncrease", VK_F8);
    g_vkFontDec   = readInt(L"Hotkeys", L"vkFontDecrease", VK_F9);
    g_vkFontInc   = readInt(L"Hotkeys", L"vkFontIncrease", VK_F10);
    g_vkReset     = readInt(L"Hotkeys", L"vkReset", VK_F6);
    g_vkReloadIni = readInt(L"Hotkeys", L"vkReloadIni", VK_F5);

    LogLine("Loaded config: uiScale=%d, fontScale=%.2f, fontStep=%.2f, speechBubbles=%d",
            g_uiScale, g_fontScale, g_fontStep, g_scaleSpeechBubbles ? 1 : 0);
}

void ShowStatusToast(const char* prefix = nullptr) {
    char uiBuf[32] = {};
    if (g_uiScale <= 0) {
        std::snprintf(uiBuf, sizeof(uiBuf), "Auto (%dx)", g_lastAutoScale);
    } else {
        std::snprintf(uiBuf, sizeof(uiBuf), "%dx", g_uiScale);
    }

    int fontPct = static_cast<int>(std::round(g_fontScale * 100.0f));
    if (prefix && prefix[0] != '\0') {
        std::snprintf(g_toastText, sizeof(g_toastText),
                      "%s  |  UI: %s  |  Fonte: %d%%",
                      prefix, uiBuf, fontPct);
    } else {
        std::snprintf(g_toastText, sizeof(g_toastText),
                      "UI: %s  |  Fonte: %d%%",
                      uiBuf, fontPct);
    }
    g_toastStartMs = GetTickCount64();
    g_toastDirty = true;
}

void EnsureRuntimeInitialized() {
    if (g_runtimeInitialized) return;
    g_runtimeInitialized = true;

    std::wstring dir = GetExeDirectory();
    g_iniPath = dir + L"\\ui_scaler.ini";
    g_logPath = dir + L"\\ui_scaler.log";

    // Truncate log on fresh launch
    FILE* f = nullptr;
    if (_wfopen_s(&f, g_logPath.c_str(), L"w") == 0 && f) {
        std::fclose(f);
    }

    LogLine("Starbound UI & Font Scaler initialized (base=0x%llX).",
            static_cast<unsigned long long>(g_base));
    LoadIniFile();

    // Initialize reusable Star::String objects via game's own constructor
    g_fnStringDefaultCtor(&g_starToastStr);
    g_fnStringDefaultCtor(&g_starEmptyStr);
    g_starStringsReady = true;

    // Brief startup banner if user has non-default settings
    if (g_uiScale != 0 || std::fabs(g_fontScale - 1.0f) > 0.005f) {
        ShowStatusToast("UI Scaler ativo");
    }
}

bool IsGameWindowFocused() {
    HWND fg = GetForegroundWindow();
    if (!fg) return false;
    DWORD fgPid = 0;
    GetWindowThreadProcessId(fg, &fgPid);
    return fgPid == GetCurrentProcessId();
}

bool CheckKeyPressedEdge(int vk, bool& prevDown) {
    bool down = (vk > 0) && ((GetAsyncKeyState(vk) & 0x8000) != 0);
    bool triggered = down && !prevDown;
    prevDown = down;
    return triggered;
}

void PollHotkeys() {
    if (!IsGameWindowFocused()) {
        g_prevUiDec = g_prevUiInc = g_prevFontDec = g_prevFontInc = g_prevReset = g_prevReload = false;
        return;
    }

    bool ctrlDown = (GetAsyncKeyState(VK_CONTROL) & 0x8000) != 0;
    if (g_requireCtrl && !ctrlDown) {
        g_prevUiDec = g_prevUiInc = g_prevFontDec = g_prevFontInc = g_prevReset = g_prevReload = false;
        return;
    }

    bool changed = false;

    if (CheckKeyPressedEdge(g_vkUiDec, g_prevUiDec)) {
        if (g_uiScale == 0) {
            g_uiScale = (g_lastAutoScale > g_minUiScale) ? (g_lastAutoScale - 1) : g_minUiScale;
        } else if (g_uiScale > g_minUiScale) {
            g_uiScale -= 1;
        } else {
            g_uiScale = 0; // wrap to Auto
        }
        changed = true;
    }

    if (CheckKeyPressedEdge(g_vkUiInc, g_prevUiInc)) {
        if (g_uiScale == 0) {
            g_uiScale = (g_lastAutoScale < g_maxUiScale) ? (g_lastAutoScale + 1) : g_maxUiScale;
        } else if (g_uiScale < g_maxUiScale) {
            g_uiScale += 1;
        } else {
            g_uiScale = 0; // wrap to Auto
        }
        changed = true;
    }

    if (CheckKeyPressedEdge(g_vkFontDec, g_prevFontDec)) {
        g_fontScale = ClampFloat(RoundToStep(g_fontScale - g_fontStep, g_fontStep),
                                 g_minFontScale, g_maxFontScale);
        changed = true;
    }

    if (CheckKeyPressedEdge(g_vkFontInc, g_prevFontInc)) {
        g_fontScale = ClampFloat(RoundToStep(g_fontScale + g_fontStep, g_fontStep),
                                 g_minFontScale, g_maxFontScale);
        changed = true;
    }

    if (CheckKeyPressedEdge(g_vkReset, g_prevReset)) {
        g_uiScale = 0;
        g_fontScale = 1.0f;
        WriteIniFile();
        LogLine("Reset settings: uiScale=Auto, fontScale=1.00");
        ShowStatusToast("Resetado");
        return;
    }

    if (CheckKeyPressedEdge(g_vkReloadIni, g_prevReload)) {
        LoadIniFile();
        ShowStatusToast("Config recarregada");
        return;
    }

    if (changed) {
        WriteIniFile();
        LogLine("Updated settings: uiScale=%d (auto=%d), fontScale=%.2f",
                g_uiScale, g_lastAutoScale, g_fontScale);
        ShowStatusToast();
    }
}

// Hook 1: Replaces CALL Star::GuiContext::setInterfaceScale inside ClientApplication::render
void __fastcall Hook_SetInterfaceScale(void* guiCtx, int autoScale) {
    g_guiContext = guiCtx;
    g_lastAutoScale = (autoScale > 0) ? autoScale : 1;

    EnsureRuntimeInitialized();
    PollHotkeys();

    int effectiveScale = (g_uiScale > 0) ? g_uiScale : g_lastAutoScale;
    *reinterpret_cast<int*>(reinterpret_cast<uint8_t*>(guiCtx) + sb::rva::GuiContext_InterfaceScaleOffset) = effectiveScale;
}

// Hook 2: Replaces Star::GuiContext::setFontSize(GuiContext*, uint32_t)
void __fastcall Hook_SetFontSize(void* guiCtx, uint32_t fontSize) {
    int scale = *reinterpret_cast<int*>(reinterpret_cast<uint8_t*>(guiCtx) + sb::rva::GuiContext_InterfaceScaleOffset);
    void** tpPtr = g_fnGuiTextPainter(guiCtx);

    float mult = g_inToastRender ? 1.0f : g_fontScale;
    float scaled = static_cast<float>(scale) * static_cast<float>(fontSize) * mult;
    uint32_t px = static_cast<uint32_t>(std::lround(scaled));
    if (px < 1) px = 1;

    g_fnTextPainterSetFontSize(*tpPtr, px);
}

// Hook 3: Replaces Star::GuiContext::setFontSize(GuiContext*, uint32_t, int) (speech bubbles)
void __fastcall Hook_SetFontSize2(void* guiCtx, uint32_t fontSize, int scale) {
    void** tpPtr = g_fnGuiTextPainter(guiCtx);

    float mult = (g_scaleSpeechBubbles && !g_inToastRender) ? g_fontScale : 1.0f;
    float scaled = static_cast<float>(scale) * static_cast<float>(fontSize) * mult;
    uint32_t px = static_cast<uint32_t>(std::lround(scaled));
    if (px < 1) px = 1;

    g_fnTextPainterSetFontSize(*tpPtr, px);
}

void RenderToastOverlay() {
    if (!g_showToast || !g_guiContext || !g_starStringsReady || g_toastStartMs == 0) {
        return;
    }

    ULONGLONG now = GetTickCount64();
    if (now < g_toastStartMs) return;
    ULONGLONG elapsed = now - g_toastStartMs;
    if (elapsed >= g_toastDurationMs) {
        g_toastStartMs = 0;
        return;
    }

    float alphaF = 1.0f;
    constexpr ULONGLONG kFadeMs = 600;
    if (elapsed > g_toastDurationMs - kFadeMs) {
        alphaF = static_cast<float>(g_toastDurationMs - elapsed) / static_cast<float>(kFadeMs);
        alphaF = ClampFloat(alphaF, 0.0f, 1.0f);
    }

    if (g_toastDirty) {
        g_fnStringClear(&g_starToastStr);
        g_fnStringAppendCStr(&g_starToastStr, g_toastText);
        g_toastDirty = false;
    }

    void* ctx = g_guiContext;
    void** tpPtr = g_fnGuiTextPainter(ctx);
    if (!tpPtr || !*tpPtr) return;

    struct ToastGuard {
        ToastGuard()  { g_inToastRender = true; }
        ~ToastGuard() { g_inToastRender = false; }
    } guard;

    g_fnGuiResetScissorRect(ctx);

    uint32_t winW = g_fnGuiWindowWidth(ctx);
    uint32_t winH = g_fnGuiWindowHeight(ctx);
    if (winW == 0 || winH == 0) return;

    uint32_t toastPx = (winH >= 1440) ? 26u : 18u;
    g_fnTextPainterSetFontSize(*tpPtr, toastPx);
    g_fnGuiSetFontDirectives(ctx, &g_starEmptyStr);
    g_fnGuiSetDefaultLineSpace(ctx);
    g_fnGuiSetFontMode(ctx, 0);

    sb::TextPositioning measurePos{};
    measurePos.pos = { 0.0f, 0.0f };
    measurePos.hAnchor = 0; // LeftAnchor
    measurePos.vAnchor = 0; // BottomAnchor
    measurePos.wrapWidthInit = 0;
    measurePos.charLimitInit = 0;

    sb::Box2F textBox{};
    g_fnGuiDetermineTextSize(ctx, &textBox, &g_starToastStr, &measurePos);

    float textW = textBox.max.x - textBox.min.x;
    float textH = textBox.max.y - textBox.min.y;
    if (textW <= 0.0f) textW = 160.0f;
    if (textH <= 0.0f) textH = static_cast<float>(toastPx);

    float padX = 16.0f;
    float padY = 9.0f;
    float boxW = textW + padX * 2.0f;
    float boxH = textH + padY * 2.0f;

    float boxMinX = (static_cast<float>(winW) - boxW) * 0.5f;
    float boxMaxX = boxMinX + boxW;
    float boxMaxY = static_cast<float>(winH) - 24.0f;
    float boxMinY = boxMaxY - boxH;

    sb::Box2F borderBox{ { boxMinX - 2.0f, boxMinY - 2.0f }, { boxMaxX + 2.0f, boxMaxY + 2.0f } };
    sb::Vec4B borderColor{ 110, 195, 255, static_cast<uint8_t>(std::lround(200.0f * alphaF)) };
    g_fnGuiDrawQuad(ctx, &borderBox, &borderColor);

    sb::Box2F bgBox{ { boxMinX, boxMinY }, { boxMaxX, boxMaxY } };
    sb::Vec4B bgColor{ 14, 18, 28, static_cast<uint8_t>(std::lround(220.0f * alphaF)) };
    g_fnGuiDrawQuad(ctx, &bgBox, &bgColor);

    sb::Vec4B textColor{ 255, 255, 255, static_cast<uint8_t>(std::lround(255.0f * alphaF)) };
    g_fnGuiSetFontColor(ctx, &textColor);

    sb::TextPositioning drawPos = measurePos;
    drawPos.pos.x = boxMinX + padX - textBox.min.x;
    drawPos.pos.y = boxMinY + padY - textBox.min.y;

    sb::Box2F outBox{};
    g_fnGuiRenderText(ctx, &outBox, &g_starToastStr, &drawPos);
}

// Hook 4: Replaces CALL Star::Cinematic::render at end of ClientApplication::render
void __fastcall Hook_PostRender(void* cinematic) {
    g_fnCinematicRender(cinematic);
    RenderToastOverlay();
}

// --- Low-level patching utilities (x64) ---

uint8_t* AllocNearAddress(uintptr_t target, size_t size) {
    SYSTEM_INFO si{};
    GetSystemInfo(&si);
    uintptr_t gran = si.dwAllocationGranularity;
    if (gran == 0) gran = 0x10000;

    constexpr uintptr_t kMaxRange = 0x60000000ULL; // ~1.5 GB (safe within +/-2 GB rel32)
    uintptr_t minAddr = (target > kMaxRange) ? (target - kMaxRange) : gran;
    uintptr_t maxAddr = target + kMaxRange;

    // Search upward first, then downward
    for (int dir = 0; dir < 2; ++dir) {
        uintptr_t cur = (target & ~(gran - 1));
        while (true) {
            if (dir == 0) {
                cur += gran;
                if (cur >= maxAddr) break;
            } else {
                if (cur <= minAddr + gran) break;
                cur -= gran;
            }

            MEMORY_BASIC_INFORMATION mbi{};
            if (VirtualQuery(reinterpret_cast<LPCVOID>(cur), &mbi, sizeof(mbi)) == 0) {
                break;
            }
            if (mbi.State == MEM_FREE) {
                uintptr_t candidate = (reinterpret_cast<uintptr_t>(mbi.BaseAddress) + gran - 1) & ~(gran - 1);
                if (candidate >= minAddr && candidate + size <= maxAddr &&
                    candidate + size <= reinterpret_cast<uintptr_t>(mbi.BaseAddress) + mbi.RegionSize) {
                    void* mem = VirtualAlloc(reinterpret_cast<LPVOID>(candidate), size,
                                             MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
                    if (mem) {
                        return static_cast<uint8_t*>(mem);
                    }
                }
            }
            if (dir == 0) {
                uintptr_t next = reinterpret_cast<uintptr_t>(mbi.BaseAddress) + mbi.RegionSize;
                if (next <= cur) break;
                cur = (next + gran - 1) & ~(gran - 1);
                cur -= gran; // loop adds gran
            } else {
                uintptr_t regionBase = reinterpret_cast<uintptr_t>(mbi.BaseAddress);
                if (regionBase <= minAddr) break;
                cur = regionBase & ~(gran - 1);
            }
        }
    }
    return nullptr;
}

uint8_t* CreateRelayJump(void* destination) {
    if (!g_relayPage) {
        g_relayPage = AllocNearAddress(g_base + sb::rva::CallSetInterfaceScale, 4096);
        if (!g_relayPage) return nullptr;
    }
    if (g_relayOffset + 16 > 4096) return nullptr;

    uint8_t* slot = g_relayPage + g_relayOffset;
    g_relayOffset += 16;

    // FF 25 00 00 00 00 <abs64>  ->  jmp qword ptr [rip+0]
    slot[0] = 0xFF;
    slot[1] = 0x25;
    slot[2] = 0x00;
    slot[3] = 0x00;
    slot[4] = 0x00;
    slot[5] = 0x00;
    uintptr_t dst = reinterpret_cast<uintptr_t>(destination);
    std::memcpy(slot + 6, &dst, sizeof(dst));
    FlushInstructionCache(GetCurrentProcess(), slot, 14);
    return slot;
}

bool VerifyBytes(uintptr_t addr, const uint8_t* expected, size_t len) {
    return std::memcmp(reinterpret_cast<const void*>(addr), expected, len) == 0;
}

bool PatchRel32Call(uintptr_t callSite, void* destination) {
    uint8_t* relay = CreateRelayJump(destination);
    if (!relay) return false;

    intptr_t diff = reinterpret_cast<intptr_t>(relay) - static_cast<intptr_t>(callSite + 5);
    if (diff < INT32_MIN || diff > INT32_MAX) return false;
    int32_t rel = static_cast<int32_t>(diff);

    DWORD oldProtect = 0;
    if (!VirtualProtect(reinterpret_cast<LPVOID>(callSite), 5, PAGE_EXECUTE_READWRITE, &oldProtect)) {
        return false;
    }
    uint8_t* p = reinterpret_cast<uint8_t*>(callSite);
    p[0] = 0xE8;
    std::memcpy(p + 1, &rel, sizeof(rel));
    VirtualProtect(reinterpret_cast<LPVOID>(callSite), 5, oldProtect, &oldProtect);
    FlushInstructionCache(GetCurrentProcess(), p, 5);
    return true;
}

bool PatchAbsoluteJump(uintptr_t funcAddr, void* destination) {
    DWORD oldProtect = 0;
    if (!VirtualProtect(reinterpret_cast<LPVOID>(funcAddr), 14, PAGE_EXECUTE_READWRITE, &oldProtect)) {
        return false;
    }
    uint8_t* p = reinterpret_cast<uint8_t*>(funcAddr);
    p[0] = 0xFF;
    p[1] = 0x25;
    p[2] = 0x00;
    p[3] = 0x00;
    p[4] = 0x00;
    p[5] = 0x00;
    uintptr_t dst = reinterpret_cast<uintptr_t>(destination);
    std::memcpy(p + 6, &dst, sizeof(dst));
    VirtualProtect(reinterpret_cast<LPVOID>(funcAddr), 14, oldProtect, &oldProtect);
    FlushInstructionCache(GetCurrentProcess(), p, 14);
    return true;
}

} // namespace

void Initialize() {
    if (g_hooksInstalled) return;

    HMODULE exeMod = GetModuleHandleW(nullptr);
    if (!exeMod) return;
    g_base = reinterpret_cast<uintptr_t>(exeMod);

    // Verify exact Starbound 1.4.4 win64 bytes at all 4 hook points before touching memory
    if (!VerifyBytes(g_base + sb::rva::CallSetInterfaceScale, sb::sig::CallSetInterfaceScale, sizeof(sb::sig::CallSetInterfaceScale)) ||
        !VerifyBytes(g_base + sb::rva::CallCinematicRender,   sb::sig::CallCinematicRender,   sizeof(sb::sig::CallCinematicRender))   ||
        !VerifyBytes(g_base + sb::rva::FnGuiSetFontSize,      sb::sig::FnGuiSetFontSize,      sizeof(sb::sig::FnGuiSetFontSize))      ||
        !VerifyBytes(g_base + sb::rva::FnGuiSetFontSize2,     sb::sig::FnGuiSetFontSize2,     sizeof(sb::sig::FnGuiSetFontSize2))) {
        // Unsupported binary version: skip hooks silently so game still runs normally
        return;
    }

    // Resolve game functions
    g_fnCinematicRender        = reinterpret_cast<FnCinematicRender>(g_base + sb::rva::FnCinematicRender);
    g_fnGuiTextPainter         = reinterpret_cast<FnGuiTextPainter>(g_base + sb::rva::FnGuiTextPainter);
    g_fnGuiWindowWidth         = reinterpret_cast<FnGuiWindowWidth>(g_base + sb::rva::FnGuiWindowWidth);
    g_fnGuiWindowHeight        = reinterpret_cast<FnGuiWindowHeight>(g_base + sb::rva::FnGuiWindowHeight);
    g_fnGuiResetScissorRect    = reinterpret_cast<FnGuiResetScissorRect>(g_base + sb::rva::FnGuiResetScissorRect);
    g_fnGuiDrawQuad            = reinterpret_cast<FnGuiDrawQuad>(g_base + sb::rva::FnGuiDrawQuad);
    g_fnGuiSetFontColor        = reinterpret_cast<FnGuiSetFontColor>(g_base + sb::rva::FnGuiSetFontColor);
    g_fnGuiSetFontMode         = reinterpret_cast<FnGuiSetFontMode>(g_base + sb::rva::FnGuiSetFontMode);
    g_fnGuiSetFontDirectives   = reinterpret_cast<FnGuiSetFontDirectives>(g_base + sb::rva::FnGuiSetFontDirectives);
    g_fnGuiSetDefaultLineSpace = reinterpret_cast<FnGuiSetDefaultLineSpace>(g_base + sb::rva::FnGuiSetDefaultLineSpace);
    g_fnGuiRenderText          = reinterpret_cast<FnGuiRenderText>(g_base + sb::rva::FnGuiRenderText);
    g_fnGuiDetermineTextSize   = reinterpret_cast<FnGuiDetermineTextSize>(g_base + sb::rva::FnGuiDetermineTextSize);
    g_fnTextPainterSetFontSize = reinterpret_cast<FnTextPainterSetFontSize>(g_base + sb::rva::FnTextPainterSetFontSize);
    g_fnStringDefaultCtor      = reinterpret_cast<FnStringDefaultCtor>(g_base + sb::rva::FnStringDefaultCtor);
    g_fnStringClear            = reinterpret_cast<FnStringClear>(g_base + sb::rva::FnStringClear);
    g_fnStringAppendCStr       = reinterpret_cast<FnStringAppendCStr>(g_base + sb::rva::FnStringAppendCStr);

    // Install hooks
    bool ok = true;
    ok &= PatchRel32Call(g_base + sb::rva::CallSetInterfaceScale, reinterpret_cast<void*>(&Hook_SetInterfaceScale));
    ok &= PatchRel32Call(g_base + sb::rva::CallCinematicRender,   reinterpret_cast<void*>(&Hook_PostRender));
    ok &= PatchAbsoluteJump(g_base + sb::rva::FnGuiSetFontSize,   reinterpret_cast<void*>(&Hook_SetFontSize));
    ok &= PatchAbsoluteJump(g_base + sb::rva::FnGuiSetFontSize2,  reinterpret_cast<void*>(&Hook_SetFontSize2));

    g_hooksInstalled = ok;
}

void Shutdown() {
    // Process is exiting; keep relay memory intact until OS teardown
}

} // namespace uiscaler
