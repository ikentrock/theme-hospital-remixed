#!/usr/bin/env bash
# Configure theme-hospital-remixed using the minimal developer debug preset.
# Requires: cmake, ninja, and core dependencies (see docs/build-macos.md or docs/build-linux.md).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Configuring theme-hospital-remixed (dev-minimal-debug)..."
cmake --preset dev-minimal-debug -S "$ROOT"
echo ""
echo "Configuration complete. Build directory: build/minimal-debug/"
echo "Next step: scripts/build-dev.sh"
