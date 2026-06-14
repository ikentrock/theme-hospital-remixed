#!/usr/bin/env bash
# Configure theme-hospital-remixed using the minimal developer debug preset.
# Requires: cmake, ninja, and core dependencies (see docs/build-macos.md or docs/build-linux.md).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v cmake &>/dev/null; then
  echo "Error: cmake not found. Install it per docs/build-macos.md or docs/build-linux.md." >&2
  exit 1
fi
if ! command -v ninja &>/dev/null; then
  echo "Error: ninja not found. Install it per docs/build-macos.md or docs/build-linux.md." >&2
  exit 1
fi

echo "Configuring theme-hospital-remixed (dev-minimal-debug)..."
cmake --preset dev-minimal-debug -S "$ROOT"
echo ""
echo "Configuration complete. Build directory: build/minimal-debug/"
echo "Next step: scripts/build-dev.sh"
