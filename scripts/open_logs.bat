@echo off
setlocal EnableExtensions EnableDelayedExpansion
set "ROOT=%~dp0..\"
set "LOGDIR=%ROOT%log"
cd /d "%ROOT%"
if not exist "%LOGDIR%" mkdir "%LOGDIR%"

:MENU
cls
echo ============================================
echo             TerminalMC Log Viewer
echo ============================================
echo.
echo Log folder: %LOGDIR%
echo.
echo 1. Apri cartella log
echo 2. Apri ultimo action log
echo 3. Apri ultimo crash log
echo 4. Apri ultimo stderr gioco
echo 5. Apri ultimo dependency install log
echo 6. Apri ultimo mouse test events log
echo 7. Lista ultimi 20 log
echo 8. Esci
echo.
set /p CHOICE="Scegli [1-8]: "
if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [logs-menu] choice=%CHOICE% >> "%TERMINALMC_ACTION_LOG%"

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
    echo Nessun log trovato per pattern: %PATTERN%
    pause
    exit /b 0
)
if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [logs-menu] open %LATEST% >> "%TERMINALMC_ACTION_LOG%"
notepad "%LOGDIR%\%LATEST%"
exit /b 0

:LISTLOGS
cls
echo Ultimi 20 log in %LOGDIR%
echo.
powershell -NoProfile -Command "Get-ChildItem -Path '%LOGDIR%' -File -Filter '*.log' | Sort-Object LastWriteTime -Descending | Select-Object -First 20 | ForEach-Object { '{0:yyyy-MM-dd HH:mm:ss}  {1}' -f $_.LastWriteTime, $_.Name }"
echo.
pause
exit /b 0
