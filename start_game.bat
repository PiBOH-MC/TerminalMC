@echo off
setlocal EnableExtensions
cd /d "%~dp0"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
set "TERMINALMC_LOG_DIR=%CD%\log"
set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"

echo [%DATE% %TIME%] [pre-menu-bat] start_game opened > "%TERMINALMC_ACTION_LOG%"

:MENU
cls
echo ============================================
echo              TerminalMC Launcher
echo ============================================
echo.
echo Versione:
if exist scripts\version (
    type scripts\version
) else (
    echo unknown
)
echo.
echo Root progetto: %CD%
echo Action log: log\actions_%STAMP%.log
echo.
echo 1. Avvia in Alacritty ^(deps\alacritty.exe^)
echo 2. Avvia nella console corrente
echo 3. Installa/Aggiorna dipendenze
echo 4. Disinstalla dipendenze
echo 5. Apri documentazione ^(md.exe in docs^)
echo 6. Test mouse
echo 7. Vedi log
echo 8. Pre-menu mouse sperimentale
echo 9. Esci
echo.
set /p CHOICE="Scegli [1-9]: "
echo [%DATE% %TIME%] [pre-menu-bat] choice=%CHOICE% >> "%TERMINALMC_ACTION_LOG%"

if "%CHOICE%"=="1" call scripts\run_alacritty.bat & goto MENU
if "%CHOICE%"=="2" call scripts\run_console.bat & goto MENU
if "%CHOICE%"=="3" call scripts\install_deps.bat & goto MENU
if "%CHOICE%"=="4" call scripts\uninstall_deps.bat & goto MENU
if "%CHOICE%"=="5" call scripts\open_docs.bat & goto MENU
if "%CHOICE%"=="6" call scripts\run_mouse_test.bat & goto MENU
if "%CHOICE%"=="7" call scripts\open_logs.bat & goto MENU
if "%CHOICE%"=="8" python scripts\pre_menu.py & goto MENU
if "%CHOICE%"=="9" exit /b 0

echo.
echo Scelta non valida.
timeout /t 1 >nul
goto MENU
