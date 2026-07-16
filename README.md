# TerminalMC

> **Retro 3D Minecraft-style Raycaster for the Terminal**

A pure-Python, zero-dependency first-person 3D raycasting engine that runs smoothly in modern terminals — especially optimized for **Alacritty**.

![Python](https://img.shields.io/badge/python-3.6+-blue.svg)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)
![Status](https://img.shields.io/badge/status-v1.0.0-brightgreen)

---

## Overview

TerminalMC brings a classic raycasting 3D experience to the terminal. It renders a fully navigable 3D world using only ASCII characters and advanced shading techniques, all while maintaining excellent performance thanks to careful engineering for GPU-accelerated terminals.

The project demonstrates that impressive real-time 3D graphics are possible with **nothing but Python's standard library**.

## Why Alacritty?

TerminalMC is specifically designed to leverage the strengths of high-performance terminals:

- **Zero flickering** — Uses only the ANSI cursor-home sequence (`\033[H`) instead of screen clearing commands
- **Minimal output** — Full-frame redraws are kept extremely lightweight
- **High frame rate** — Targets ~25 FPS with smooth movement
- **GPU acceleration** — Benefits directly from Alacritty’s Vulkan/OpenGL rendering pipeline

This results in a fluid, retro-style 3D experience that feels surprisingly responsive inside a terminal.

## Features

- **Real Raycasting Engine** — DDA-based raycasting with proper wall distance calculation and perspective projection
- **Multiple Block Types** — Stone (`#`), Wood (`Y`), Wool (`W`), and Grass (`G`) with distinct visual shading
- **Dynamic Shading** — Four-level character density shading (`░▒▓█`) with side-hit darkening for depth
- **Interactive Sandbox** — Break blocks and place new wood blocks in real time
- **Cross-Platform Input** — Non-blocking keyboard input on Windows (`msvcrt`) and Unix/macOS (`termios` + `select`)
- **Pure Standard Library** — No external dependencies whatsoever
- **Flicker-Free Rendering** — Specifically optimized for terminals like Alacritty, Kitty, and WezTerm

## Requirements

- Python 3.6 or higher
- A modern terminal emulator (Alacritty strongly recommended)

## Installation

No installation required.

```bash
# Clone the repository
git clone https://github.com/yourusername/terminalmc.git
cd terminalmc

# Run the game
python minecraft_terminal.py
```

## Quick Start

1. Open your terminal (preferably Alacritty)
2. Run the game:

   ```bash
   python minecraft_terminal.py
   ```

3. **Recommended**: Press `Ctrl` + `-` (or `Cmd` + `-` on macOS) 1–3 times to reduce font size so the 100×32 viewport fits comfortably.

For the best experience in Alacritty, consider adding this to your config:

```toml
# ~/.config/alacritty/alacritty.toml
[window]
dimensions = { columns = 100, lines = 34 }

[font]
size = 9.0   # or smaller depending on your display
```

## Controls

| Key          | Action                                      |
|--------------|---------------------------------------------|
| `W`          | Move forward                                |
| `S`          | Move backward                               |
| `A`          | Strafe left                                 |
| `D`          | Strafe right                                |
| `←`          | Turn left                                   |
| `→`          | Turn right                                  |
| `Space`      | **Interact** — Break block or place `Y` (wood) |
| `Q`          | Quit game                                   |

## Map Legend

| Character | Block Type |
|-----------|------------|
| `#`       | Stone      |
| `Y`       | Wood       |
| `W`       | Wool       |
| `G`       | Grass      |
| `.`       | Empty      |

## Technical Details

- **Rendering Resolution**: Fixed at 100×32 characters
- **Raycasting**: 100 vertical rays per frame
- **Field of View**: 60°
- **Movement Speed**: Tuned for comfortable terminal navigation
- **Collision**: Simple sliding collision detection
- **Frame Rate**: ~25 FPS (capped for smoothness)

## Screenshots

The game renders a shaded 3D world directly in your terminal:

```
                  ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
                  ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒
                  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
```

*(Actual gameplay is significantly more detailed and dynamic.)*

## Project Structure

```
.
├── minecraft_terminal.py   # Complete game (single file)
├── README.md
├── CHANGELOG.md
└── arenaai.md              # Development guidelines for agents
```

## Development

See [arenaai.md](arenaai.md) for architectural rules, testing guidelines, and ideas for future extensions.

## License

This project is released under the MIT License.

## Acknowledgments

Inspired by classic raycasting engines (Wolfenstein 3D, early Doom) and the incredible performance of modern terminal emulators.

---

**Enjoy the retro voxel experience — entirely in your terminal.**