@echo off
setlocal
set "SB_DIR=%~1"
if "%SB_DIR%"=="" set "SB_DIR=D:\SteamLibrary\steamapps\common\Starbound"

if not exist "%~dp0build\dbghelp.dll" (
    echo [ERRO] build\dbghelp.dll nao encontrada. Execute build.bat primeiro.
    exit /b 1
)

if not exist "%SB_DIR%\win64\starbound.exe" (
    echo [ERRO] starbound.exe nao encontrado em "%SB_DIR%\win64".
    exit /b 1
)

copy /Y "%~dp0build\dbghelp.dll" "%SB_DIR%\win64\dbghelp.dll"
if errorlevel 1 exit /b 1

rem Limpa eventuais arquivos intermediarios de build copiados por engano
for %%F in (dbghelp.exp dbghelp.lib dbghelp_proxy.obj ui_scaler.obj dbghelp_thunks.obj) do (
    if exist "%SB_DIR%\win64\%%F" del /F /Q "%SB_DIR%\win64\%%F"
)

echo.
echo Instalado com sucesso em: "%SB_DIR%\win64\dbghelp.dll"
echo Inicie o Starbound normalmente pela Steam.
