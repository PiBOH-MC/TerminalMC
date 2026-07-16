# TerminalMC

**English version:** [README.en.md](README.en.md)

TerminalMC è un sandbox voxel 3D da terminale ispirato a Minecraft, renderizzato con output ASCII/ANSI TrueColor.

Autore: PiBOH  
Sito: https://piboh.github.io/

## Avvio rapido

Esegui dalla root del progetto:

```bat
start_game.bat
```

Opzione consigliata:

```text
1. Avvia in Alacritty (consigliato)
```

Alacritty deve essere posizionato qui:

```text
deps/alacritty.exe
```

## Struttura progetto

```text
TerminalMC/
├─ start_game.bat
├─ main.py
├─ mouse_test.py
├─ requirements.txt
├─ README.en.md
├─ README.it.md
├─ scripts/
├─ deps/
├─ docs/
├─ log/
└─ worlds/
```

## Comandi principali

```text
W/A/S/D        Movimento
Frecce         Rotazione camera yaw/pitch
Mouse          Supporto visuale/click quando disponibile
Click sx/E     Mining
Click dx/Q     Building
Spazio         Salto
1-5            Selezione blocco hotbar
P o F5         Salvataggio manuale
O              Cambia intervallo autosave
ESC            Menu pausa
```

## Salvataggi e log

Salvataggi mondi:

```text
worlds/
```

Log:

```text
log/
```

File versione:

```text
scripts/version
```
