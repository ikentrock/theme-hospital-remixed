#!/usr/bin/env bash
# Build theme-hospital-remixed using the minimal developer debug preset.
# Run scripts/configure-dev.sh first if build/ does not exist.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ ! -d "$ROOT/build/minimal-debug" ]; then
  echo "Build directory not found. Running configure first..."
  "$ROOT/scripts/configure-dev.sh"
fi

echo "Building theme-hospital-remixed..."
cmake --build --preset dev-minimal-debug
echo ""
echo "Build complete."
if [[ "$(uname)" == "Darwin" ]]; then
  echo "Binary: build/minimal-debug/CorsixTH/CorsixTH.app"
else
  echo "Binary: build/minimal-debug/CorsixTH/CorsixTH"
fi
echo "Next step: scripts/run-dev.sh"
