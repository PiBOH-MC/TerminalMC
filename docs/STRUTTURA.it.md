# Struttura progetto TerminalMC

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

## File root

```text
start_game.bat      Launcher principale
main.py             Sorgente del gioco
mouse_test.py       Diagnostica mouse
requirements.txt    Dipendenze Python
```

## scripts/

Contiene script launcher e utility:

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

Metti qui i binari esterni:

```text
deps/alacritty.exe
```

## docs/

Documentazione. I documenti localizzati usano i suffissi `.en.md` e `.it.md`.

## log/

Log con timestamp.

## worlds/

File di salvataggio dei mondi.
