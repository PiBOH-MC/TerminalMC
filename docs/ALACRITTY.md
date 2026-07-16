# Avvio con Alacritty

TerminalMC è configurato per essere avviato con `alacritty.exe` nella root del progetto.

## Struttura attesa

```text
TerminalMC/
├─ alacritty.exe
├─ main.py
├─ requirements.txt
├─ TerminalMC.bat
├─ run_alacritty.bat
└─ worlds/
```

## Avvio consigliato

Doppio click su:

```text
TerminalMC.bat
```

oppure:

```text
run_alacritty.bat
```

`TerminalMC.bat` prova ad aprire `alacritty.exe` dalla root del progetto. Se non lo trova, usa la console corrente come fallback.

## Nota

`alacritty.exe` non viene distribuito dal progetto: va copiato manualmente nella root del progetto.

## Launcher aggiornato

Usa dalla root:

```bat
start_game.bat
```

Poi scegli:

```text
1. Avvia in Alacritty
```

Lo script usato internamente è:

```bat
scripts\run_alacritty.bat
```

Il comando è intenzionalmente semplice e basato sul test funzionante:

```bat
start alacritty.exe -e cmd.exe /k "scripts\run_console.bat"
```
