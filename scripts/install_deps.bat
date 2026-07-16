@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
if not defined TERMINALMC_ACTION_LOG set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
echo [%DATE% %TIME%] [script] install_deps.bat install dependencies >> "%TERMINALMC_ACTION_LOG%"
python -m pip install -r requirements.txt > "log\dependency_install_%STAMP%.log" 2>&1
if errorlevel 1 (
    echo ERRORE: installazione dipendenze fallita. Vedi log\dependency_install_%STAMP%.log
) else (
    echo Dipendenze installate correttamente. Log: log\dependency_install_%STAMP%.log
)
pause
