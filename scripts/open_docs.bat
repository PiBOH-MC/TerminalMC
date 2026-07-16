@echo off
setlocal EnableExtensions
set "ROOT=%~dp0..\"
set "DOCS=%ROOT%docs\"
cd /d "%DOCS%"

set "DOC_LANG=%TERMINALMC_DOC_LANG%"
if "%DOC_LANG%"=="" set "DOC_LANG=en"

if /I "%DOC_LANG%"=="en" (
    set "DOC_SUFFIX=en"
    set "TITLE=TerminalMC Documentation Menu"
    set "PROMPT=Choose [1-8]: "
    set "EXIT_LABEL=Exit"
) else (
    set "DOC_SUFFIX=it"
    set "TITLE=Menu documentazione TerminalMC"
    set "PROMPT=Scegli [1-8]: "
    set "EXIT_LABEL=Esci"
)

:MENU
cls
echo ============================================
echo          %TITLE%
echo ============================================
echo.
echo 1. README.%DOC_SUFFIX%.md
if /I "%DOC_SUFFIX%"=="en" (echo 2. INSTRUCTIONS.en.md) else (echo 2. ISTRUZIONI.it.md)
echo 3. ALACRITTY.%DOC_SUFFIX%.md
if /I "%DOC_SUFFIX%"=="en" (echo 4. SAVES.en.md) else (echo 4. SALVATAGGI.it.md)
if /I "%DOC_SUFFIX%"=="en" (echo 5. STRUCTURE.en.md) else (echo 5. STRUTTURA.it.md)
echo 6. CHANGELOG.md
echo 7. arenaai.md
echo 8. %EXIT_LABEL%
echo.
set /p CHOICE="%PROMPT%"

if "%CHOICE%"=="8" exit /b 0

set "DOC="
if "%CHOICE%"=="1" set "DOC=README.%DOC_SUFFIX%.md"
if "%CHOICE%"=="2" if /I "%DOC_SUFFIX%"=="en" (set "DOC=INSTRUCTIONS.en.md") else (set "DOC=ISTRUZIONI.it.md")
if "%CHOICE%"=="3" set "DOC=ALACRITTY.%DOC_SUFFIX%.md"
if "%CHOICE%"=="4" if /I "%DOC_SUFFIX%"=="en" (set "DOC=SAVES.en.md") else (set "DOC=SALVATAGGI.it.md")
if "%CHOICE%"=="5" if /I "%DOC_SUFFIX%"=="en" (set "DOC=STRUCTURE.en.md") else (set "DOC=STRUTTURA.it.md")
if "%CHOICE%"=="6" set "DOC=CHANGELOG.md"
if "%CHOICE%"=="7" set "DOC=arenaai.md"

if "%DOC%"=="" goto MENU

REM Silent fallback: if localized document is missing, open English without warning.
if not exist "%DOCS%%DOC%" (
    if "%CHOICE%"=="1" set "DOC=README.en.md"
    if "%CHOICE%"=="2" set "DOC=INSTRUCTIONS.en.md"
    if "%CHOICE%"=="3" set "DOC=ALACRITTY.en.md"
    if "%CHOICE%"=="4" set "DOC=SAVES.en.md"
    if "%CHOICE%"=="5" set "DOC=STRUCTURE.en.md"
)

if defined TERMINALMC_ACTION_LOG echo [%DATE% %TIME%] [docs-menu] lang=%DOC_LANG% open %DOC% >> "%TERMINALMC_ACTION_LOG%"

if exist "%DOCS%md.exe" (
    start "TerminalMC Docs" "%DOCS%md.exe" "%DOCS%%DOC%"
    goto MENU
)

where md.exe >nul 2>nul
if not errorlevel 1 (
    start "TerminalMC Docs" md.exe "%DOCS%%DOC%"
    goto MENU
)

if /I "%DOC_LANG%"=="en" (
    echo md.exe not found. Opening with Notepad.
) else (
    echo md.exe non trovato. Apertura con Notepad.
)
notepad "%DOCS%%DOC%"
goto MENU
