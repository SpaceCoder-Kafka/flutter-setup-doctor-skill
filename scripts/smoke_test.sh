#!/usr/bin/env bash
set -euo pipefail

WORKDIR="${HOME}/flutter_training"
APP_NAME="smoke_test_app"

mkdir -p "$WORKDIR"
cd "$WORKDIR"

if [ ! -d "$APP_NAME" ]; then
  fvm flutter create "$APP_NAME"
fi

cd "$APP_NAME"
fvm flutter run
