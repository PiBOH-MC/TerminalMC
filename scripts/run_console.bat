@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
if not defined TERMINALMC_ACTION_LOG set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
set "TERMINALMC_LOG_STAMP=%STAMP%"
set "TERMINALMC_LOG_DIR=%CD%\log"

echo [%DATE% %TIME%] [script] run_console.bat start >> "%TERMINALMC_ACTION_LOG%"
echo TerminalMC - console mode
echo Project root: %CD%
echo Game script: main.py
echo Log stamp: %STAMP%
echo.

echo [INFO] Installing/updating dependencies... log\dependency_install_%STAMP%.log
echo [%DATE% %TIME%] [script] run_console.bat install dependencies >> "%TERMINALMC_ACTION_LOG%"
python -m pip install -r requirements.txt > "log\dependency_install_%STAMP%.log" 2>&1
if errorlevel 1 (
    echo ERRORE: installazione dipendenze fallita. Vedi log\dependency_install_%STAMP%.log
    pause
    exit /b 1
)

echo [INFO] Starting TerminalMC...
echo [INFO] stderr log: log\terminalmc_stderr_%STAMP%.log
echo.
echo [%DATE% %TIME%] [script] run_console.bat launch main.py >> "%TERMINALMC_ACTION_LOG%"
python main.py 2> "log\terminalmc_stderr_%STAMP%.log"

echo.
echo TerminalMC terminato.
echo Log disponibili in: log\
pause
