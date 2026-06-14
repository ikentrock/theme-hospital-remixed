#!/usr/bin/env bash
# Run theme-hospital-remixed (minimal debug build).
# Handles macOS .app bundle and Linux executable automatically.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ "$(uname)" == "Darwin" ]]; then
  APP="$ROOT/build/minimal-debug/CorsixTH/CorsixTH.app"
  if [ ! -d "$APP" ]; then
    echo "Error: $APP not found. Run scripts/build-dev.sh first." >&2
    exit 1
  fi
  MACOS_BIN="$APP/Contents/MacOS/CorsixTH"
  if [ ! -f "$MACOS_BIN" ]; then
    echo "Error: $MACOS_BIN not found. Run scripts/build-dev.sh first." >&2
    exit 1
  fi
  exec "$MACOS_BIN" "$@"
else
  BIN="$ROOT/build/minimal-debug/CorsixTH/CorsixTH"
  if [ ! -f "$BIN" ]; then
    echo "Error: $BIN not found. Run scripts/build-dev.sh first." >&2
    exit 1
  fi
  exec "$BIN" "$@"
fi
