@echo off
setlocal
set "ROOT=%~dp0..\"
cd /d "%ROOT%"
if not exist "alacritty.exe" (
    echo ERRORE: alacritty.exe non trovato nella root del progetto.
    echo Percorso atteso: %ROOT%alacritty.exe
    pause
    exit /b 1
)
start "TerminalMC" alacritty.exe -e cmd.exe /k "scripts\run_console.bat"
exit /b 0
