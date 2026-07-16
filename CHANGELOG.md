# Changelog

All notable changes to TerminalMC.

## [1.0.0] - 2026-07-15

### Added
- **Complete Raycasting 3D Engine**  
  Full raycasting implementation with proper wall distance calculation, camera projection, and vertical line rendering using only standard library.

- **Cross-Platform Non-Blocking Input**  
  Uses `msvcrt` on Windows and `termios` + `select` on Unix/macOS. Supports WASD movement and arrow keys without blocking.

- **Character-Based Shading & Depth**  
  Four levels of density shading (`░▒▓█`) for stone, wood, wool, and grass blocks. Side hits are rendered slightly darker for depth perception.

- **Sandbox Interactivity**  
  Press `Space` to break the block directly in front of the player or place a wood block (`Y`) in empty space.

- **Alacritty Optimization**  
  Zero screen clearing commands. Uses only `\033[H` (cursor home) + full frame buffer redraw for flicker-free high-performance rendering.

- **Pure Python - Zero Dependencies**  
  Runs with just Python 3 standard library (`math`, `sys`, `time`, `os`, `select`, `termios`, `tty`, `msvcrt`).

- **Fixed Resolution**  
  Hardcoded 100×32 character screen for reliable performance.

### Technical
- Player movement with simple sliding collision detection.
- Raycasting uses DDA algorithm.
- 25 FPS target loop.
- Proper terminal state restoration on exit.
- Cursor hiding during gameplay.

Initial public release.
