@echo off
setlocal
set "ROOT=%~dp0..\"
set "DOCS=%ROOT%docs\"
cd /d "%DOCS%"

:MENU
cls
echo ============================================
echo          TerminalMC Documentation
echo ============================================
echo.
echo 1. ISTRUZIONI.md
echo 2. CHANGELOG.md
echo 3. SALVATAGGI.md
echo 4. ALACRITTY.md
echo 5. arenaai.md
echo 6. STRUCTURE.md
echo 7. Esci
echo.
set /p CHOICE="Scegli documento [1-7]: "

if "%CHOICE%"=="7" exit /b 0

set "DOC="
if "%CHOICE%"=="1" set "DOC=ISTRUZIONI.md"
if "%CHOICE%"=="2" set "DOC=CHANGELOG.md"
if "%CHOICE%"=="3" set "DOC=SALVATAGGI.md"
if "%CHOICE%"=="4" set "DOC=ALACRITTY.md"
if "%CHOICE%"=="5" set "DOC=arenaai.md"
if "%CHOICE%"=="6" set "DOC=STRUCTURE.md"

if "%DOC%"=="" goto MENU

if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [docs-menu] open %DOC% >> "%TERMINALMC_ACTION_LOG%"

if exist "%DOCS%md.exe" (
    start "TerminalMC Docs" "%DOCS%md.exe" "%DOCS%%DOC%"
    goto MENU
)

where md.exe >nul 2>nul
if not errorlevel 1 (
    start "TerminalMC Docs" md.exe "%DOCS%%DOC%"
    goto MENU
)

echo md.exe non trovato. Apro con notepad come fallback.
notepad "%DOCS%%DOC%"
goto MENU
