# TerminalMC - Project Structure

## Root

```text
TerminalMC/
├─ start_game.bat
├─ main.py
├─ mouse_test.py
├─ requirements.txt
├─ scripts/
├─ deps/
├─ docs/
├─ log/
└─ worlds/
```

## scripts/

Contiene launcher e utility di supporto:

```text
scripts/pre_menu.py
scripts/version
scripts/run_console.bat
scripts/run_alacritty.bat
scripts/install_deps.bat
scripts/uninstall_deps.bat
scripts/open_docs.bat
scripts/run_mouse_test.bat
```

## File Python principali in root

I file principali sono tornati nella root per massima compatibilità con launcher, IDE e comandi diretti:

```text
main.py
mouse_test.py
requirements.txt
```

## deps/

Contiene dipendenze binarie locali non Python.

Alacritty va qui:

```text
deps/alacritty.exe
```

## docs/

Contiene documentazione Markdown.

## log/

Contiene log con timestamp.

## worlds/

Contiene salvataggi mondo JSON.
