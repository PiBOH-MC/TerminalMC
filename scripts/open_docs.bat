@echo off
setlocal EnableExtensions
set "ROOT=%~dp0..\"
set "DOCS=%ROOT%docs\"
cd /d "%DOCS%"

:MENU
cls
echo ============================================
echo          TerminalMC Documentation Menu
echo ============================================
echo.
echo English documents:
echo  1. ISTRUZIONI.en.md
echo  2. ALACRITTY.en.md
echo  3. SALVATAGGI.en.md
echo  4. STRUCTURE.en.md
echo.
echo Documenti italiani:
echo  5. ISTRUZIONI.it.md
echo  6. ALACRITTY.it.md
echo  7. SALVATAGGI.it.md
echo  8. STRUCTURE.it.md
echo.
echo English-only project documents:
echo  9. CHANGELOG.md
echo 10. arenaai.md
echo.
echo 11. Exit / Esci
echo.
set /p CHOICE="Choose / Scegli [1-11]: "

if "%CHOICE%"=="11" exit /b 0

set "DOC="
if "%CHOICE%"=="1" set "DOC=ISTRUZIONI.en.md"
if "%CHOICE%"=="2" set "DOC=ALACRITTY.en.md"
if "%CHOICE%"=="3" set "DOC=SALVATAGGI.en.md"
if "%CHOICE%"=="4" set "DOC=STRUCTURE.en.md"
if "%CHOICE%"=="5" set "DOC=ISTRUZIONI.it.md"
if "%CHOICE%"=="6" set "DOC=ALACRITTY.it.md"
if "%CHOICE%"=="7" set "DOC=SALVATAGGI.it.md"
if "%CHOICE%"=="8" set "DOC=STRUCTURE.it.md"
if "%CHOICE%"=="9" set "DOC=CHANGELOG.md"
if "%CHOICE%"=="10" set "DOC=arenaai.md"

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

echo md.exe not found / md.exe non trovato. Opening with Notepad.
notepad "%DOCS%%DOC%"
goto MENU
