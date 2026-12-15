cmake_minimum_required(VERSION 3.25)
cmake_policy(SET CMP0141 NEW)
set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT "Embedded")

project(StarboundUIScaler LANGUAGES CXX ASM_MASM)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(dbghelp SHARED
    src/dbghelp_proxy.cpp
    src/ui_scaler.cpp
    src/dbghelp_thunks.asm
    src/dbghelp.def
)

target_include_directories(dbghelp PRIVATE src)

if(MSVC)
    target_compile_options(dbghelp PRIVATE $<$<COMPILE_LANGUAGE:CXX>:/W4 /O2 /EHsc /utf-8>)
    # Static CRT so dbghelp.dll has zero VC++ runtime version dependency
    set_property(TARGET dbghelp PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded")
endif()

target_link_libraries(dbghelp PRIVATE user32)
