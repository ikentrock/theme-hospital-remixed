# Development Setup

This guide covers building theme-hospital-remixed on macOS, Windows, and Linux.

## Quick Start (minimal build)

The minimal build requires only core dependencies and is the fastest path to
a working binary. It disables optional features (movies, update check, MIDI).

**Prerequisites:** Git, CMake 3.14+, Ninja, and core libraries.
See the platform guide for your OS:
- [macOS](build-macos.md)
- [Linux](build-linux.md)
- [Windows](build-windows.md)

**Clone:**
```bash
git clone https://github.com/YOUR_USERNAME/theme-hospital-remixed
cd theme-hospital-remixed
```

**Configure:**
```bash
cmake --preset dev-minimal-debug
```

**Build:**
```bash
cmake --build --preset dev-minimal-debug
```

**Run:**
```bash
./build/minimal-debug/CorsixTH/CorsixTH
```

## Theme Hospital data files

This fork does **not** include the original Theme Hospital commercial assets.
You must provide your own legally obtained copy.

**Legal sources:**
- [GOG.com — Theme Hospital](https://www.gog.com/game/theme_hospital)
- EA App / Origin (Theme Hospital is free to claim)
- Original CD (any region)

When prompted on first launch, point the game to the folder containing:
```
Data/
Levels/
QData/
```
This is typically the root of the Theme Hospital installation directory.

## Helper scripts

The `scripts/` directory provides wrappers around the cmake commands for the minimal developer build.

### Unix (macOS and Linux)

```bash
# First time only — configure the build system:
./scripts/configure-dev.sh

# Build the game:
./scripts/build-dev.sh

# Run the game:
./scripts/run-dev.sh
```

These scripts auto-configure before building if the build directory is missing.

### Windows

```powershell
# First time only:
scripts\configure-dev.bat

# Build:
scripts\build-dev.bat

# Run:
scripts\run-dev.bat
```

Using the scripts is equivalent to `cmake --preset dev-minimal-debug` + `cmake --build --preset dev-minimal-debug`. Use the cmake commands directly if you need to pass extra flags or use a different preset.

## Available presets

```bash
cmake --list-presets
```

Key presets added for this fork:

| Preset | Use case |
|--------|---------|
| `dev-minimal-debug` | Everyday development (recommended) |
| `dev-minimal-release` | Performance testing without full release overhead |
| `linux-dev` | Linux: full dev build with sanitizers and tests |
| `win-dev` | Windows: full dev build with VS 2022 |
| `macos-arm64-rel` | macOS Apple Silicon release build |
| `macos-x64-rel` | macOS Intel release build |

## Full build

To enable all features, first install optional dependencies (FFmpeg, curl,
RtMidi) per your platform guide, then use a platform-specific full preset:

```bash
cmake --preset linux-dev       # Linux
cmake --preset macos-arm64-rel # macOS Apple Silicon
cmake --preset win-dev         # Windows
cmake --build --preset <preset>
```

## Running unit tests

Tests require `ENABLE_UNIT_TESTS=ON` and Catch2. The minimal presets leave
tests off. To run tests:

```bash
cmake --preset linux-dev
cmake --build --preset linux-dev
ctest --preset linux-dev
```

## Troubleshooting

| Error | Fix |
|-------|-----|
| `Could not find SDL2` | Install SDL2 per your platform guide |
| `Could not find Lua` | Install Lua 5.3 or 5.4 per your platform guide |
| `Could not find Freetype` | Install FreeType2 per your platform guide |
| `Invalid Theme Hospital folder` | Point to a directory with `Data/`, `Levels/`, `QData/` |
| `ninja: command not found` | Install Ninja per your platform guide |
