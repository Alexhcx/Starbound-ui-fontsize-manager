#pragma once

#include <cstdint>

namespace sb {

// Verified against Starbound Vanilla 1.4.4 (win64/starbound.exe)
// MD5: 3169817692d882c4a547d1e8db788eed, ImageBase: 0x140000000
namespace rva {
    // Call site inside Star::ClientApplication::render (0x1400220a0):
    //   140022130: E8 5B 83 82 00  CALL Star::GuiContext::setInterfaceScale
    constexpr uintptr_t CallSetInterfaceScale = 0x00022130;

    // Call site at end of Star::ClientApplication::render:
    //   140022345: E8 16 60 88 00  CALL Star::Cinematic::render
    constexpr uintptr_t CallCinematicRender   = 0x00022345;
    constexpr uintptr_t FnCinematicRender     = 0x008A8360;

    // Star::GuiContext methods
    constexpr uintptr_t FnGuiSetInterfaceScale    = 0x0084A490; // [RCX + 0x70] = EDX
    constexpr uintptr_t FnGuiSetFontSize          = 0x0084A430; // 43 bytes: TextPainter::setFontSize(scale * size)
    constexpr uintptr_t FnGuiSetFontSize2         = 0x0084A460; // 43 bytes: speech bubbles (size * scale)
    constexpr uintptr_t FnGuiTextPainter          = 0x0084A6B0; // shared_ptr<TextPainter>* (GuiContext*)
    constexpr uintptr_t FnGuiWindowWidth          = 0x0084A910; // uint (GuiContext*)
    constexpr uintptr_t FnGuiWindowHeight         = 0x0084A7D0; // uint (GuiContext*)
    constexpr uintptr_t FnGuiResetScissorRect     = 0x0084A300; // void (GuiContext*)
    constexpr uintptr_t FnGuiDrawQuad             = 0x00848DD0; // void (GuiContext*, Box2F*, Vec4B*)
    constexpr uintptr_t FnGuiSetFontColor         = 0x0084A3A0; // void (GuiContext*, Vec4B*)
    constexpr uintptr_t FnGuiSetFontMode          = 0x0084A3C0; // void (GuiContext*, int)
    constexpr uintptr_t FnGuiSetFontDirectives    = 0x0084A3E0; // void (GuiContext*, String*)
    constexpr uintptr_t FnGuiSetDefaultLineSpace  = 0x0084A380; // void (GuiContext*)
    constexpr uintptr_t FnGuiRenderText           = 0x0084A200; // Box2F* (GuiContext*, Box2F* out, String*, TextPositioning*)
    constexpr uintptr_t FnGuiDetermineTextSize    = 0x00847C60; // Box2F* (GuiContext*, Box2F* out, String*, TextPositioning*)

    // Star::TextPainter methods
    constexpr uintptr_t FnTextPainterSetFontSize  = 0x00823FB0; // void (TextPainter*, uint)

    // Star::String methods (ABI-safe construction/mutation via game's own methods)
    constexpr uintptr_t FnStringDefaultCtor       = 0x000C1630; // String* (String*)
    constexpr uintptr_t FnStringClear             = 0x000C7A80; // void (String*)
    constexpr uintptr_t FnStringAppendCStr        = 0x000C7800; // void (String*, const char*)

    // Field offsets
    constexpr uintptr_t GuiContext_InterfaceScaleOffset = 0x70; // int m_interfaceScale
}

// Expected prologue/call bytes for safety verification before patching
namespace sig {
    constexpr uint8_t CallSetInterfaceScale[5] = { 0xE8, 0x5B, 0x83, 0x82, 0x00 };
    constexpr uint8_t CallCinematicRender[5]   = { 0xE8, 0x16, 0x60, 0x88, 0x00 };
    constexpr uint8_t FnGuiSetFontSize[16]     = {
        0x48, 0x89, 0x5C, 0x24, 0x08, 0x57, 0x48, 0x83,
        0xEC, 0x20, 0x8B, 0x59, 0x70, 0x8B, 0xFA, 0xE8
    };
    constexpr uint8_t FnGuiSetFontSize2[16]    = {
        0x48, 0x89, 0x5C, 0x24, 0x08, 0x57, 0x48, 0x83,
        0xEC, 0x20, 0x41, 0x8B, 0xD8, 0x8B, 0xFA, 0xE8
    };
}

// Verified Starbound ABI types (x64 MSVC)
struct alignas(8) StarString {
    uint8_t storage[32];
};
static_assert(sizeof(StarString) == 32, "Star::String must be 32 bytes");

struct Vec2F {
    float x;
    float y;
};

struct Box2F {
    Vec2F min;
    Vec2F max;
};
static_assert(sizeof(Box2F) == 16, "Star::Box<float,2> must be 16 bytes");

struct Vec4B {
    uint8_t r;
    uint8_t g;
    uint8_t b;
    uint8_t a;
};
static_assert(sizeof(Vec4B) == 4, "Star::Vector<uint8_t,4> must be 4 bytes");

// Verified from Star::TextPositioning::TextPositioning (0x140822ab0)
struct TextPositioning {
    Vec2F pos;                  // +0x00
    uint32_t hAnchor;           // +0x08 (0 = Left, 1 = Mid, 2 = Right)
    uint32_t vAnchor;           // +0x0C (0 = Bottom, 1 = Mid, 2 = Top)
    uint32_t wrapWidthData;     // +0x10
    uint8_t  wrapWidthInit;     // +0x14
    uint8_t  pad1[3];           // +0x15
    uint32_t charLimitData;     // +0x18
    uint8_t  charLimitInit;     // +0x1C
    uint8_t  pad2[3];           // +0x1D
};
static_assert(sizeof(TextPositioning) == 32, "Star::TextPositioning must be 32 bytes");

} // namespace sb
