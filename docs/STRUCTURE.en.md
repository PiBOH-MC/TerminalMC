# TerminalMC Project Structure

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

## Root files

```text
start_game.bat      Main launcher
main.py             Game source
mouse_test.py       Mouse diagnostics
requirements.txt    Python dependencies
```

## scripts/

Contains launcher scripts and utilities:

```text
scripts/version
scripts/run_console.bat
scripts/run_alacritty.bat
scripts/install_deps.bat
scripts/uninstall_deps.bat
scripts/open_docs.bat
scripts/open_logs.bat
scripts/run_mouse_test.bat
scripts/pre_menu.py
```

## deps/

Place external binaries here:

```text
deps/alacritty.exe
```

## docs/

Documentation. Localized documents use `.en.md` and `.it.md` suffixes.

## log/

Timestamped logs.

## worlds/

World save files.
