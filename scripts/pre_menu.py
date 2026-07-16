from __future__ import annotations

import os
import re
import subprocess
import sys
import time
from typing import Dict, List, Optional

try:
    from blessed import Terminal
except ModuleNotFoundError:
    raise SystemExit(10)

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
SCRIPTS = os.path.join(ROOT, "scripts")
LOG_DIR = os.environ.get("TERMINALMC_LOG_DIR", os.path.join(ROOT, "log"))
STAMP = os.environ.get("TERMINALMC_LOG_STAMP", time.strftime("%Y%m%d_%H%M%S"))
ACTION_LOG = os.environ.get("TERMINALMC_ACTION_LOG", os.path.join(LOG_DIR, f"actions_{STAMP}.log"))
LANG = os.environ.get("TERMINALMC_LANG", "en").lower()


def log_action(message: str) -> None:
    os.makedirs(LOG_DIR, exist_ok=True)
    with open(ACTION_LOG, "a", encoding="utf-8") as f:
        f.write(f"[{time.strftime('%Y-%m-%d %H:%M:%S')}] [pre-menu] {message}\n")


def enable_mouse() -> str:
    return "\x1b[?1000h\x1b[?1002h\x1b[?1006h"


def disable_mouse() -> str:
    return "\x1b[?1006l\x1b[?1002l\x1b[?1000l"


def parse_mouse(seq: str) -> Optional[tuple[int, int, int, bool, bool]]:
    m = re.search(r"\x1b\[<(\d+);(\d+);(\d+)([Mm])", seq)
    if not m:
        return None
    code = int(m.group(1))
    return code & 3, int(m.group(2)), int(m.group(3)), m.group(4) == "M", (code & 32) == 32


def collect(term: Terminal, first: object) -> str:
    seq = str(first)
    if not seq.startswith("\x1b"):
        return seq
    deadline = time.perf_counter() + 0.035
    while time.perf_counter() < deadline:
        nxt = term.inkey(timeout=0.002)
        if not nxt:
            break
        seq += str(nxt)
        if parse_mouse(seq) is not None:
            break
        if re.search(r"\x1b\[[0-9;?]*[A-Za-z~]$", seq):
            break
    return seq


class PreMenu:
    def __init__(self) -> None:
        self.term = Terminal()
        self.selected = 0
        self.option_rows: Dict[int, int] = {}
        if LANG == "it":
            self.options = [
                ("Avvia in Alacritty", "run_alacritty.bat"),
                ("Avvia nella console corrente", "run_console.bat"),
                ("Installa/Aggiorna dipendenze", "install_deps.bat"),
                ("Disinstalla dipendenze", "uninstall_deps.bat"),
                ("Apri menu documentazione", "open_docs.bat"),
                ("Test mouse", "run_mouse_test.bat"),
                ("Vedi log", "open_logs.bat"),
                ("Esci", ""),
            ]
        else:
            self.options = [
                ("Start in Alacritty", "run_alacritty.bat"),
                ("Start in current console", "run_console.bat"),
                ("Install/Update dependencies", "install_deps.bat"),
                ("Uninstall dependencies", "uninstall_deps.bat"),
                ("Open documentation menu", "open_docs.bat"),
                ("Mouse test", "run_mouse_test.bat"),
                ("View logs", "open_logs.bat"),
                ("Exit", ""),
            ]

    def run_script(self, script: str) -> None:
        if not script:
            return
        path = os.path.join(SCRIPTS, script)
        log_action(f"execute script: {script}")
        subprocess.call(["cmd.exe", "/c", path], cwd=ROOT)

    def draw(self) -> None:
        width = max(70, int(self.term.width or 90))
        height = max(20, int(self.term.height or 24))
        lines = [" " * width for _ in range(height)]
        self.option_rows.clear()

        def put(y: int, text: str, center: bool = True) -> None:
            if 0 <= y < height:
                safe = text[:width - 2]
                x = max(1, (width - len(safe)) // 2) if center else 1
                lines[y] = lines[y][:x] + safe + lines[y][x + len(safe):]

        put(2, "============================================")
        put(3, "TerminalMC Pre-Launcher" if LANG != "it" else "Pre-Launcher TerminalMC")
        put(4, "============================================")
        version_path = os.path.join(SCRIPTS, "version")
        version = open(version_path, "r", encoding="utf-8").read().strip() if os.path.exists(version_path) else "unknown"
        put(6, f"Version: {version}" if LANG != "it" else f"Versione: {version}")
        put(7, f"Action log: {os.path.relpath(ACTION_LOG, ROOT)}" if LANG != "it" else f"Log azioni: {os.path.relpath(ACTION_LOG, ROOT)}")
        put(9, "Use arrows/W/S, ENTER/Space, or mouse click" if LANG != "it" else "Usa frecce/W/S, INVIO/Spazio o click mouse")

        base = 11
        for i, (label, _script) in enumerate(self.options):
            row = base + i
            self.option_rows[i] = row
            marker = ">" if i == self.selected else " "
            put(row, f"{marker} {i + 1}. {label}")

        put(height - 2, "ESC exits | Mouse movement is ignored to avoid event flood" if LANG != "it" else "ESC esce | Il movimento mouse è ignorato per evitare flood di eventi")
        sys.stdout.write("\x1b[2J\x1b[H" + "\n".join(lines))
        sys.stdout.flush()

    def clicked_index(self, y: int) -> Optional[int]:
        row = y - 1
        for index, option_row in self.option_rows.items():
            if row == option_row:
                return index
        return None

    def run(self) -> int:
        log_action("pre-menu opened")
        with self.term.fullscreen(), self.term.hidden_cursor(), self.term.cbreak():
            sys.stdout.write(enable_mouse())
            sys.stdout.flush()
            try:
                while True:
                    self.draw()
                    key = self.term.inkey(timeout=0.1)
                    if not key:
                        continue
                    raw = collect(self.term, key)
                    mouse = parse_mouse(raw)
                    name = key.name or ""
                    value = raw.lower()

                    if mouse is not None:
                        button, x, y, pressed, motion = mouse
                        if pressed and not motion:
                            idx = self.clicked_index(y)
                            log_action(f"mouse click x={x} y={y} button={button} clicked_index={idx}")
                            if idx is not None:
                                self.selected = idx
                                label, script = self.options[self.selected]
                                log_action(f"selected by mouse: {self.selected + 1} {label}")
                                if not script:
                                    return 0
                                sys.stdout.write(disable_mouse() + "\x1b[2J\x1b[H")
                                sys.stdout.flush()
                                self.run_script(script)
                        continue

                    if (name == "KEY_ESCAPE" and raw == "\x1b") or value == "\x03":
                        log_action("exit by keyboard")
                        return 0
                    if name == "KEY_UP" or value in {"w", "\x1b[a"}:
                        self.selected = (self.selected - 1) % len(self.options)
                        log_action(f"keyboard up -> {self.selected + 1} {self.options[self.selected][0]}")
                    elif name == "KEY_DOWN" or value in {"s", "\x1b[b"}:
                        self.selected = (self.selected + 1) % len(self.options)
                        log_action(f"keyboard down -> {self.selected + 1} {self.options[self.selected][0]}")
                    elif name == "KEY_ENTER" or value in {"\n", "\r", " "}:
                        label, script = self.options[self.selected]
                        log_action(f"selected by keyboard: {self.selected + 1} {label}")
                        if not script:
                            return 0
                        sys.stdout.write(disable_mouse() + "\x1b[2J\x1b[H")
                        sys.stdout.flush()
                        self.run_script(script)
            finally:
                sys.stdout.write(disable_mouse() + "\x1b[0m\x1b[2J\x1b[H")
                sys.stdout.flush()


if __name__ == "__main__":
    raise SystemExit(PreMenu().run())
