# TerminalMC

## Version
`0.1.21-alpha`

TerminalMC is a terminal-based 3D voxel sandbox inspired by Minecraft, rendered with ASCII/ANSI TrueColor output.

The project follows Semantic Versioning and Keep a Changelog.

## Stack

- Python 3
- `blessed`
- Alacritty with 24-bit TrueColor
- ANSI/Unicode terminal rendering
- Async game loop with `asyncio`

## Run commands

From the project root:

```bat
start_game.bat
```

Manual dependency install:

```bat
python -m pip install -r requirements.txt
```

Manual game start:

```bat
python main.py
```

## Code style

- Object-oriented architecture.
- Async game loop.
- Static typing annotations.
- Italian code comments are allowed for project continuity.
- Logical double buffering to reduce ANSI flicker.

## Constraints

- Target: 60 FPS.
- Terminal target: Alacritty.
- Rendering target: TrueColor ANSI.
- Logs are timestamped in `log/`.
- Saves are JSON files in `worlds/`.
- Version is read from `scripts/version`.

## Current architecture

- `start_game.bat`: main pre-launcher.
- `main.py`: game source.
- `mouse_test.py`: mouse diagnostics.
- `requirements.txt`: Python dependencies.
- `scripts/`: launchers and utilities.
- `docs/`: documentation.
- `deps/`: local binaries, including `deps/alacritty.exe`.
- `log/`: timestamped logs.
- `worlds/`: world saves.

## Initial changelog summary

### [0.1.0-alpha] - 2026-07-16

- Terminal environment setup.
- Async game loop and HUD.
- Procedural voxel world.
- TrueColor block palette.
- Voxel raycasting renderer.
- First-person movement.
- Mining and building.
- Hotbar.
