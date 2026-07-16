@echo off
setlocal EnableExtensions EnableDelayedExpansion
set "ROOT=%~dp0..\"
set "LOGDIR=%ROOT%log"
cd /d "%ROOT%"
if not exist "%LOGDIR%" mkdir "%LOGDIR%"
if not defined TERMINALMC_LANG set "TERMINALMC_LANG=en"

:MENU
cls
if /I "%TERMINALMC_LANG%"=="it" goto MENU_IT

echo ============================================
echo             TerminalMC Log Viewer
echo ============================================
echo.
echo Log folder: %LOGDIR%
echo.
echo 1. Open log folder
echo 2. Open latest action log
echo 3. Open latest crash log
echo 4. Open latest game stderr log
echo 5. Open latest dependency install log
echo 6. Open latest mouse test events log
echo 7. List latest 20 logs
echo 8. Exit
echo.
set /p CHOICE="Choose [1-8]: "
goto HANDLE

:MENU_IT
echo ============================================
echo             Visualizzatore log TerminalMC
echo ============================================
echo.
echo Cartella log: %LOGDIR%
echo.
echo 1. Apri cartella log
echo 2. Apri ultimo action log
echo 3. Apri ultimo crash log
echo 4. Apri ultimo stderr gioco
echo 5. Apri ultimo log installazione dipendenze
echo 6. Apri ultimo log eventi mouse test
echo 7. Lista ultimi 20 log
echo 8. Esci
echo.
set /p CHOICE="Scegli [1-8]: "

:HANDLE
if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [logs-menu] lang=%TERMINALMC_LANG% choice=%CHOICE% >> "%TERMINALMC_ACTION_LOG%"
if "%CHOICE%"=="1" start "TerminalMC Logs" "%LOGDIR%" & goto MENU
if "%CHOICE%"=="2" call :OPENLATEST "actions_*.log" & goto MENU
if "%CHOICE%"=="3" call :OPENLATEST "terminalmc_crash_*.log" & goto MENU
if "%CHOICE%"=="4" call :OPENLATEST "terminalmc_stderr_*.log" & goto MENU
if "%CHOICE%"=="5" call :OPENLATEST "dependency_install_*.log" & goto MENU
if "%CHOICE%"=="6" call :OPENLATEST "mouse_test_events_*.log" & goto MENU
if "%CHOICE%"=="7" call :LISTLOGS & goto MENU
if "%CHOICE%"=="8" exit /b 0
goto MENU

:OPENLATEST
set "PATTERN=%~1"
set "LATEST="
for /f "delims=" %%F in ('dir /b /a:-d /o:-d "%LOGDIR%\%PATTERN%" 2^>nul') do (
    set "LATEST=%%F"
    goto :FOUND
)
:FOUND
if "%LATEST%"=="" (
    echo.
    if /I "%TERMINALMC_LANG%"=="it" (echo Nessun log trovato per pattern: %PATTERN%) else (echo No log found for pattern: %PATTERN%)
    pause
    exit /b 0
)
if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [logs-menu] open %LATEST% >> "%TERMINALMC_ACTION_LOG%"
notepad "%LOGDIR%\%LATEST%"
exit /b 0

:LISTLOGS
cls
if /I "%TERMINALMC_LANG%"=="it" (echo Ultimi 20 log in %LOGDIR%) else (echo Latest 20 logs in %LOGDIR%)
echo.
powershell -NoProfile -Command "Get-ChildItem -Path '%LOGDIR%' -File -Filter '*.log' | Sort-Object LastWriteTime -Descending | Select-Object -First 20 | ForEach-Object { '{0:yyyy-MM-dd HH:mm:ss}  {1}' -f $_.LastWriteTime, $_.Name }"
echo.
pause
exit /b 0
