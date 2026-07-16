#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
mkdir -p log
STAMP="$(date +%Y%m%d_%H%M%S)"
export TERMINALMC_LOG_STAMP="$STAMP"
export TERMINALMC_LOG_DIR="$ROOT/log"
export TERMINALMC_ACTION_LOG="$ROOT/log/actions_${STAMP}.log"
python3 -m pip install -r requirements.txt > "log/dependency_install_${STAMP}.log" 2>&1
python3 main.py 2> "log/terminalmc_stderr_${STAMP}.log"
