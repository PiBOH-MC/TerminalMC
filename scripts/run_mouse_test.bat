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
echo Mouse test. Premi ESC per uscire.
echo Eventi salvati in: log\mouse_test_events_%STAMP%.log
echo.
echo [%DATE% %TIME%] [script] run_mouse_test.bat launch mouse_test.py >> "%TERMINALMC_ACTION_LOG%"
python mouse_test.py 2> "log\mouse_test_stderr_%STAMP%.log"
echo Mouse test terminato. Log: log\mouse_test_events_%STAMP%.log e log\mouse_test_stderr_%STAMP%.log
pause
