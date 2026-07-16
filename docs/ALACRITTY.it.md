# TerminalMC - Alacritty

TerminalMC può essere avviato tramite il binario locale di Alacritty posizionato nella cartella dipendenze del progetto.

## Percorso atteso

```text
TerminalMC/
├─ deps/
│  └─ alacritty.exe
├─ start_game.bat
└─ scripts/
```

## Avvio consigliato

Esegui dalla root del progetto:

```bat
start_game.bat
```

Poi scegli:

```text
1. Avvia in Alacritty (consigliato)
```

## Comando interno

Il launcher usa `scripts/run_alacritty.bat`, che avvia:

```bat
deps\alacritty.exe -o font.size=5.0 -o window.dimensions.columns=180 -o window.dimensions.lines=52 -e cmd.exe /k "scripts\run_console.bat"
```

Se la tua build di Alacritty non supporta `-o`, rimuovi quelle opzioni da `scripts/run_alacritty.bat`.
