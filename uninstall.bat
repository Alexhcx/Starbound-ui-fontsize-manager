@echo off
setlocal
set "SB_DIR=%~1"
if "%SB_DIR%"=="" set "SB_DIR=D:\SteamLibrary\steamapps\common\Starbound"

if exist "%SB_DIR%\win64\dbghelp.dll" del /F /Q "%SB_DIR%\win64\dbghelp.dll"
if exist "%SB_DIR%\win64\ui_scaler.log" del /F /Q "%SB_DIR%\win64\ui_scaler.log"

echo Desinstalacao concluida em "%SB_DIR%\win64" (ui_scaler.ini mantido caso exista).
