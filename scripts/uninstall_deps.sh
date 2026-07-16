#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
mkdir -p log
STAMP="$(date +%Y%m%d_%H%M%S)"
python3 -m pip uninstall -y blessed pynput wcwidth six > "log/dependency_uninstall_${STAMP}.log" 2>&1 || true
echo "Dipendenze disinstallate. Log: log/dependency_uninstall_${STAMP}.log"
echo "I salvataggi in worlds/ non sono stati rimossi."
