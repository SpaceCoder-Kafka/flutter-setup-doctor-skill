#!/usr/bin/env bash
set -euo pipefail

echo "[1] OS"
uname -s
sw_vers

echo "[2] SHELL"
echo "$SHELL"

echo "[3] HOMEBREW"
if command -v brew >/dev/null 2>&1; then
  brew --version
else
  echo "brew is missing"
fi

echo "[4] BASE TOOLS"
for cmd in git curl unzip; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "$cmd: OK"
  else
    echo "$cmd: MISSING"
  fi
done
