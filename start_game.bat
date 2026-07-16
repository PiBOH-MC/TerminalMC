@echo off
setlocal
cd /d "%~dp0"
if not exist log mkdir log
for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%I"
set "TERMINALMC_LOG_STAMP=%STAMP%"
set "TERMINALMC_LOG_DIR=%CD%\log"
set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
echo [%DATE% %TIME%] [pre-menu-bat] start_game opened > "%TERMINALMC_ACTION_LOG%"

python scripts\pre_menu.py
if not errorlevel 10 exit /b %ERRORLEVEL%

REM Fallback testuale se blessed/python pre-menu non parte.
:MENU
cls
echo ============================================
echo              TerminalMC Launcher
echo ============================================
echo Versione:
if exist scripts\version type scripts\version
echo.
echo Action log: log\actions_%STAMP%.log
echo.
echo 1. Avvia in Alacritty ^(alacritty.exe in root^)
echo 2. Avvia nella console corrente
echo 3. Installa/Aggiorna dipendenze
echo 4. Disinstalla dipendenze
echo 5. Apri documentazione ^(md.exe in docs^)
echo 6. Test mouse
echo 7. Esci
echo.
set /p CHOICE="Scegli [1-7]: "
echo [%DATE% %TIME%] [pre-menu-bat] choice=%CHOICE% >> "%TERMINALMC_ACTION_LOG%"
if "%CHOICE%"=="1" call scripts\run_alacritty.bat & goto MENU
if "%CHOICE%"=="2" call scripts\run_console.bat & goto MENU
if "%CHOICE%"=="3" call scripts\install_deps.bat & goto MENU
if "%CHOICE%"=="4" call scripts\uninstall_deps.bat & goto MENU
if "%CHOICE%"=="5" call scripts\open_docs.bat & goto MENU
if "%CHOICE%"=="6" call scripts\run_mouse_test.bat & goto MENU
if "%CHOICE%"=="7" exit /b 0
goto MENU
