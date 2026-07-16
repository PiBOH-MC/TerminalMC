#!/usr/bin/env python3
"""
TerminalMC - Retro Minecraft 3D Raycaster for Terminal (Alacritty optimized)
Pure Python, no external dependencies.
"""

import sys
import time
import math
import os

# Cross-platform input setup
try:
    import msvcrt
    IS_WINDOWS = True
except ImportError:
    import termios
    import tty
    import select
    IS_WINDOWS = False

# Constants
SCREEN_WIDTH = 100
SCREEN_HEIGHT = 32
MAP_WIDTH = 16
MAP_HEIGHT = 16
FOV = math.pi / 3.0  # ~60 degrees
MOVE_SPEED = 0.15
ROT_SPEED = 0.06
MAX_RAY_DIST = 20.0

# Map: #=stone, Y=wood, W=wool, G=grass, .=empty
MAP = [
    "################",
    "#..............#",
    "#....W....W....#",
    "#..##..##..##..#",
    "#..##..##..##..#",
    "#....Y....Y....#",
    "#..............#",
    "#..##..##..##..#",
    "#..##..##..##..#",
    "#....G....G....#",
    "#..............#",
    "#..##..##..##..#",
    "#..##..##..##..#",
    "#....W....W....#",
    "#..............#",
    "################",
]

# Make mutable
map_data = [list(row) for row in MAP]

# Player state
player_x = 2.5
player_y = 2.5
player_angle = 1.5  # facing somewhat into the map

# Terminal settings for unix
old_settings = None
fd = None

def setup_terminal():
    global old_settings, fd
    if not IS_WINDOWS:
        fd = sys.stdin.fileno()
        old_settings = termios.tcgetattr(fd)
        tty.setraw(fd)

def restore_terminal():
    global old_settings, fd
    if not IS_WINDOWS and old_settings is not None:
        termios.tcsetattr(fd, termios.TCSADRAIN, old_settings)

def get_key():
    if IS_WINDOWS:
        if msvcrt.kbhit():
            ch = msvcrt.getch()
            if ch in (b'\xe0', b'\x00'):
                ch2 = msvcrt.getch()
                mapping = {
                    b'K': 'LEFT',
                    b'M': 'RIGHT',
                    b'H': 'UP',
                    b'P': 'DOWN',
                }
                return mapping.get(ch2)
            else:
                try:
                    k = ch.decode('ascii', errors='ignore').lower()
                    if k:
                        return k
                except:
                    pass
        return None
    else:
        # Unix non-blocking
        if select.select([sys.stdin], [], [], 0)[0]:
            ch = sys.stdin.read(1)
            if ch == '\x1b':
                # Arrow keys
                if select.select([sys.stdin], [], [], 0.1)[0]:
                    ch2 = sys.stdin.read(1)
                    if ch2 == '[':
                        if select.select([sys.stdin], [], [], 0.1)[0]:
                            ch3 = sys.stdin.read(1)
                            if ch3 == 'A': return 'UP'
                            if ch3 == 'B': return 'DOWN'
                            if ch3 == 'C': return 'RIGHT'
                            if ch3 == 'D': return 'LEFT'
                return 'ESC'
            if ch.isalpha():
                return ch.lower()
            return ch
        return None

def move(dx, dy):
    global player_x, player_y
    new_x = player_x + dx
    new_y = player_y + dy
    # Check collision with simple slide
    if (0 <= int(new_x) < MAP_WIDTH and 0 <= int(new_y) < MAP_HEIGHT and
            map_data[int(new_y)][int(new_x)] == '.'):
        player_x = new_x
        player_y = new_y
    else:
        # Try x only
        if (0 <= int(new_x) < MAP_WIDTH and
                map_data[int(new_y)][int(player_x)] == '.'):
            player_x = new_x
        # Try y only
        if (0 <= int(new_y) < MAP_HEIGHT and
                map_data[int(player_y)][int(new_x)] == '.'):
            player_y = new_y

def interact():
    global map_data
    # Look ~1.2 units ahead in facing direction
    look_x = player_x + math.cos(player_angle) * 1.2
    look_y = player_y + math.sin(player_angle) * 1.2
    mx = int(look_x)
    my = int(look_y)
    if 0 <= mx < MAP_WIDTH and 0 <= my < MAP_HEIGHT:
        if map_data[my][mx] != '.':
            # Break the block
            map_data[my][mx] = '.'
        else:
            # Place wood block
            map_data[my][mx] = 'Y'

def get_wall_char(dist, block, side):
    if dist <= 0:
        dist = 0.001
    # Closer walls = denser (brighter) shade
    intensity = max(0.0, min(1.0, 1.0 - (dist / 8.0)))
    idx = int(intensity * 3)
    idx = max(0, min(3, idx))
    
    shades = {
        '#': ['░', '▒', '▓', '█'],
        'Y': ['░', '▒', '▓', '█'],
        'W': ['░', '▒', '▓', '█'],
        'G': ['░', '▒', '▓', '█'],
    }
    shade_list = shades.get(block, ['░', '▒', '▓', '█'])
    char = shade_list[idx]
    if side:
        # Side hit walls are slightly darker
        darker_idx = max(0, idx - 1)
        char = shade_list[darker_idx]
    return char

def cast_ray(px, py, ray_angle):
    ray_dir_x = math.cos(ray_angle)
    ray_dir_y = math.sin(ray_angle)
    
    map_x = int(px)
    map_y = int(py)
    
    delta_dist_x = abs(1 / ray_dir_x) if abs(ray_dir_x) > 1e-9 else 1e30
    delta_dist_y = abs(1 / ray_dir_y) if abs(ray_dir_y) > 1e-9 else 1e30
    
    step_x = 1 if ray_dir_x > 0 else -1
    step_y = 1 if ray_dir_y > 0 else -1
    
    side_dist_x = (map_x + 1 - px) * delta_dist_x if ray_dir_x > 0 else (px - map_x) * delta_dist_x
    side_dist_y = (map_y + 1 - py) * delta_dist_y if ray_dir_y > 0 else (py - map_y) * delta_dist_y
    
    hit = False
    side = 0
    block = '.'
    
    steps = 0
    while not hit and steps < 100:
        steps += 1
        if side_dist_x < side_dist_y:
            side_dist_x += delta_dist_x
            map_x += step_x
            side = 0
        else:
            side_dist_y += delta_dist_y
            map_y += step_y
            side = 1
        
        if map_x < 0 or map_x >= MAP_WIDTH or map_y < 0 or map_y >= MAP_HEIGHT:
            break
        
        cell = map_data[map_y][map_x]
        if cell != '.':
            hit = True
            block = cell
    
    if hit:
        if side == 0:
            perp_wall_dist = (map_x - px + (1 - step_x) / 2) / ray_dir_x
        else:
            perp_wall_dist = (map_y - py + (1 - step_y) / 2) / ray_dir_y
        perp_wall_dist = abs(perp_wall_dist)
        if perp_wall_dist < 0.001:
            perp_wall_dist = 0.001
        return perp_wall_dist, block, side
    else:
        return MAX_RAY_DIST, '.', 0

def render():
    screen = [[' ' for _ in range(SCREEN_WIDTH)] for _ in range(SCREEN_HEIGHT)]
    
    for x in range(SCREEN_WIDTH):
        # Normalized camera X from -1.0 to 1.0
        camera_x = 2 * x / SCREEN_WIDTH - 1.0
        ray_angle = player_angle + camera_x * (FOV / 2.0)
        
        perp_dist, block, side = cast_ray(player_x, player_y, ray_angle)
        
        # Calculate vertical line height (tuned for good proportions)
        line_height = int(SCREEN_HEIGHT / (perp_dist * 0.75))
        line_height = max(1, min(SCREEN_HEIGHT, line_height))
        
        wall_start = (SCREEN_HEIGHT - line_height) // 2
        wall_end = (SCREEN_HEIGHT + line_height) // 2
        
        wall_start = max(0, wall_start)
        wall_end = min(SCREEN_HEIGHT, wall_end)
        
        for y in range(SCREEN_HEIGHT):
            if y < wall_start:
                screen[y][x] = ' '   # ceiling
            elif y >= wall_end:
                screen[y][x] = '·'   # floor
            else:
                screen[y][x] = get_wall_char(perp_dist, block, side)
    
    # Build and output complete frame using only cursor-home (no clear)
    frame = '\033[H'
    for row in screen:
        frame += ''.join(row) + '\n'
    
    sys.stdout.write(frame)
    sys.stdout.flush()

def main():
    global player_angle
    setup_terminal()
    try:
        # Hide cursor for cleaner look
        sys.stdout.write("\033[?25l")
        sys.stdout.flush()
        
        while True:
            key = get_key()
            if key:
                k = key.lower() if isinstance(key, str) and key.isalpha() else key
                
                if k == 'q' or key == 'ESC':
                    break
                elif k == 'w':
                    dx = math.cos(player_angle) * MOVE_SPEED
                    dy = math.sin(player_angle) * MOVE_SPEED
                    move(dx, dy)
                elif k == 's':
                    dx = -math.cos(player_angle) * MOVE_SPEED
                    dy = -math.sin(player_angle) * MOVE_SPEED
                    move(dx, dy)
                elif k == 'a':
                    dx = -math.sin(player_angle) * MOVE_SPEED
                    dy = math.cos(player_angle) * MOVE_SPEED
                    move(dx, dy)
                elif k == 'd':
                    dx = math.sin(player_angle) * MOVE_SPEED
                    dy = -math.cos(player_angle) * MOVE_SPEED
                    move(dx, dy)
                elif key == ' ':
                    interact()
                elif key == 'LEFT':
                    player_angle -= ROT_SPEED
                elif key == 'RIGHT':
                    player_angle += ROT_SPEED
            
            # Keep angle normalized
            player_angle = player_angle % (2 * math.pi)
            
            render()
            
            # Target ~25 FPS
            time.sleep(0.025)
            
    except KeyboardInterrupt:
        pass
    finally:
        restore_terminal()
        # Restore cursor and clean exit
        sys.stdout.write("\033[?25h\n")
        sys.stdout.flush()
        print("Thanks for playing TerminalMC!")
        sys.stdout.flush()

if __name__ == "__main__":
    main()
