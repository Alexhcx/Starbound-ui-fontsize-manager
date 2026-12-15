@echo off
setlocal

set "VCVARS="
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if exist "%VSWHERE%" (
    for /f "usebackq delims=" %%I in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do (
        if exist "%%I\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=%%I\VC\Auxiliary\Build\vcvars64.bat"
    )
)

if not defined VCVARS if exist "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
if not defined VCVARS if exist "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvars64.bat"
if not defined VCVARS if exist "C:\Program Files\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
if not defined VCVARS if exist "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

if not defined VCVARS (
    echo [ERRO] Visual Studio x64 Build Tools nao encontrado.
    exit /b 1
)

call "%VCVARS%" >nul
if errorlevel 1 exit /b 1

if not exist "%~dp0build" mkdir "%~dp0build"

ml64.exe /nologo /c /Fo"%~dp0build\dbghelp_thunks.obj" "%~dp0src\dbghelp_thunks.asm"
if errorlevel 1 exit /b 1

cl.exe /nologo /std:c++17 /O2 /MT /W4 /EHsc /utf-8 /LD ^
    /I"%~dp0src" ^
    /Fo"%~dp0build\\" ^
    /Fe"%~dp0build\dbghelp.dll" ^
    "%~dp0src\dbghelp_proxy.cpp" ^
    "%~dp0src\ui_scaler.cpp" ^
    "%~dp0build\dbghelp_thunks.obj" ^
    /link /DEF:"%~dp0src\dbghelp.def" user32.lib
if errorlevel 1 exit /b 1

echo.
echo Build concluido com sucesso: "%~dp0build\dbghelp.dll"
