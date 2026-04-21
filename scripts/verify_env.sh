#!/usr/bin/env bash
set -euo pipefail

echo "[FVM]"
if command -v fvm >/dev/null 2>&1; then
  fvm --version
else
  echo "fvm: MISSING"
fi

echo "[FLUTTER]"
if command -v fvm >/dev/null 2>&1; then
  fvm flutter --version || true
  fvm flutter doctor -v || true
fi

echo "[DEVICES]"
if command -v fvm >/dev/null 2>&1; then
  fvm flutter devices || true
fi
