# TerminalMC - Alacritty

TerminalMC can be launched through the local Alacritty binary placed in the project dependency folder.

## Expected location

```text
TerminalMC/
├─ deps/
│  └─ alacritty.exe
├─ start_game.bat
└─ scripts/
```

## Recommended launch

Run from the project root:

```bat
start_game.bat
```

Then choose:

```text
1. Start in Alacritty (recommended)
```

## Internal command

The launcher uses `scripts/run_alacritty.bat`, which starts:

```bat
deps\alacritty.exe -o font.size=5.0 -o window.dimensions.columns=180 -o window.dimensions.lines=52 -e cmd.exe /k "scripts\run_console.bat"
```

If your Alacritty build does not support `-o`, remove those options from `scripts/run_alacritty.bat`.
