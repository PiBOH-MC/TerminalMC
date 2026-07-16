@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
if not defined TERMINALMC_ACTION_LOG set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
python -m pip uninstall -y blessed pynput wcwidth six > "log\dependency_uninstall_%STAMP%.log" 2>&1
echo Disinstallazione completata. Log: log\dependency_uninstall_%STAMP%.log
echo I salvataggi in worlds\ non sono stati rimossi.
pause
