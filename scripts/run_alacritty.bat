@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
if not defined TERMINALMC_ACTION_LOG set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
if not defined TERMINALMC_LANG set "TERMINALMC_LANG=en"
if not exist "deps\alacritty.exe" (
    if /I "%TERMINALMC_LANG%"=="it" (
        echo ERRORE: alacritty.exe non trovato nella cartella deps.
        echo Percorso atteso: %ROOT%deps\alacritty.exe
        echo.
        echo Copia alacritty.exe in deps\ e rilancia.
    ) else (
        echo ERROR: alacritty.exe was not found in the deps folder.
        echo Expected path: %ROOT%deps\alacritty.exe
        echo.
        echo Copy alacritty.exe into deps\ and run again.
    )
    pause
    exit /b 1
)
echo [%DATE% %TIME%] [script] run_alacritty.bat start deps\alacritty.exe >> "%TERMINALMC_ACTION_LOG%"
start "TerminalMC" deps\alacritty.exe -o font.size=5.0 -o window.dimensions.columns=180 -o window.dimensions.lines=52 -e cmd.exe /k "scripts\run_console.bat"
exit /b 0
