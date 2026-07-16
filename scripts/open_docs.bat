@echo off
setlocal
set "ROOT=%~dp0..\"
set "DOCS=%ROOT%docs\"
cd /d "%DOCS%"
echo Documentazione TerminalMC
echo.
echo 1. ISTRUZIONI.md
echo 2. CHANGELOG.md
echo 3. SALVATAGGI.md
echo 4. ALACRITTY.md
echo 5. arenaai.md
echo.
set /p CHOICE="Scegli documento [1-5]: "
set "DOC=ISTRUZIONI.md"
if "%CHOICE%"=="2" set "DOC=CHANGELOG.md"
if "%CHOICE%"=="3" set "DOC=SALVATAGGI.md"
if "%CHOICE%"=="4" set "DOC=ALACRITTY.md"
if "%CHOICE%"=="5" set "DOC=arenaai.md"
if exist "%DOCS%md.exe" (
    start "TerminalMC Docs" "%DOCS%md.exe" "%DOCS%%DOC%"
    exit /b 0
)
where md.exe >nul 2>nul
if not errorlevel 1 (
    start "TerminalMC Docs" md.exe "%DOCS%%DOC%"
    exit /b 0
)
echo md.exe non trovato. Apro con notepad come fallback.
notepad "%DOCS%%DOC%"
