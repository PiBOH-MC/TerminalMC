@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist log mkdir log
if not defined TERMINALMC_LOG_STAMP for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TERMINALMC_LOG_STAMP=%%I"
set "STAMP=%TERMINALMC_LOG_STAMP%"
if not defined TERMINALMC_ACTION_LOG set "TERMINALMC_ACTION_LOG=%CD%\log\actions_%STAMP%.log"
if not exist "deps\alacritty.exe" (
    echo ERRORE: alacritty.exe non trovato nella cartella deps.
    echo Percorso atteso: %ROOT%deps\alacritty.exe
    echo.
    echo Copia alacritty.exe in deps\ e rilancia.
    pause
    exit /b 1
)
echo [%DATE% %TIME%] [script] run_alacritty.bat start deps\alacritty.exe >> "%TERMINALMC_ACTION_LOG%"
REM Font piccolo e finestra ampia per aumentare la visuale iniziale.
REM Se la tua versione di Alacritty non supporta -o/--option, rimuovi le opzioni -o qui sotto.
start "TerminalMC" deps\alacritty.exe -o font.size=5.0 -o window.dimensions.columns=180 -o window.dimensions.lines=52 -e cmd.exe /k "scripts\run_console.bat"
exit /b 0
