# Building on macOS

## Prerequisites

Install [Homebrew](https://brew.sh):
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Minimal build dependencies

Sufficient for `dev-minimal-debug` and `dev-minimal-release`:

```bash
brew install cmake ninja lua freetype libpng sdl2 sdl2_mixer
```

### Full build dependencies (optional)

```bash
brew install ffmpeg curl rtmidi
```

## Configure and build (minimal)

```bash
cmake --preset dev-minimal-debug
cmake --build --preset dev-minimal-debug
```

### vcpkg setup (for release builds only)

Release presets (`macos-arm64-rel`, `macos-x64-rel`) use vcpkg for reproducible dependencies.
Bootstrap vcpkg if you haven't already:

```bash
git clone https://github.com/microsoft/vcpkg ~/vcpkg
~/vcpkg/bootstrap-vcpkg.sh
```

Then set the toolchain in your CMake configure command:
```bash
cmake --preset macos-arm64-rel -DCMAKE_TOOLCHAIN_FILE=~/vcpkg/scripts/buildsystems/vcpkg.cmake
```

For everyday development, the minimal presets use Homebrew and do not need vcpkg.

## Configure and build (release)

For Apple Silicon:
```bash
cmake --preset macos-arm64-rel
cmake --build --preset macos-arm64-rel
```

For Intel:
```bash
cmake --preset macos-x64-rel
cmake --build --preset macos-x64-rel
```

Note: release presets use vcpkg. If vcpkg is not set up, use the minimal
presets for local development instead.

## Run

```bash
./build/minimal-debug/CorsixTH/CorsixTH
```

## Notes

- macOS builds use the Xcode Clang toolchain by default.
- Apple Silicon (M1/M2/M3): use `macos-arm64-rel` for release; the minimal
  preset is architecture-agnostic.
- If you see `brew: command not found`, add Homebrew to your PATH per the
  Homebrew installer output.
