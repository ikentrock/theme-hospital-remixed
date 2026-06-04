# Building on Windows

## Prerequisites

### Toolchain

- [Visual Studio 2022](https://visualstudio.microsoft.com/) — install the
  **"Desktop development with C++"** workload
- CMake 3.14+ (install via VS installer or [cmake.org](https://cmake.org/download/))
- Git for Windows

### Ninja (for minimal presets)

```powershell
winget install Ninja-build.Ninja
```

### Dependencies via vcpkg

The Windows release presets use [vcpkg](https://github.com/microsoft/vcpkg).
Bootstrap it once:

```powershell
git clone https://github.com/microsoft/vcpkg C:\vcpkg
C:\vcpkg\bootstrap-vcpkg.bat
```

For the minimal presets, install core packages:

```powershell
C:\vcpkg\vcpkg install sdl2 sdl2-mixer lua freetype libpng zlib --triplet x64-windows
```

### Optional packages (for full build with movies, update check, MIDI)

```powershell
C:\vcpkg\vcpkg install ffmpeg libcurl rtmidi --triplet x64-windows
```

## Minimal build

```powershell
cmake --preset dev-minimal-debug -DCMAKE_TOOLCHAIN_FILE=C:\vcpkg\scripts\buildsystems\vcpkg.cmake
cmake --build --preset dev-minimal-debug
```

## Full developer build

```powershell
cmake --preset win-dev
cmake --build --preset win-dev
```

## Run

```
build\minimal-debug\CorsixTH\CorsixTH.exe
```

## Notes

- Release presets (`win-x64-rel`, `win-x86-rel`) download a soundfont and
  Unicode font at configure time via `FETCH_SOUNDFONT` and `FETCH_UNICODE_FONT`.
- The `win-dev` preset enables unit tests and AnimView.
- Ensure vcpkg is in your PATH, or pass `-DCMAKE_TOOLCHAIN_FILE` explicitly.
