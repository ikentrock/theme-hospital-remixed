# CorsixTH Repository Audit

**Audited:** 2026-06-04
**Upstream:** https://github.com/CorsixTH/CorsixTH
**Branch:** master

---

## 1. Project Overview

CorsixTH is an open-source reimplementation of the Theme Hospital game engine. The codebase is split into two layers:

- **C++ layer** (32 `.cpp` files, 27 `.h` files in `CorsixTH/Src/`): Low-level engine concerns — SDL2 windowing and rendering, audio playback via SDL_mixer, ISO filesystem reader for the original game data archives, Lua VM bootstrap, RNC (compressed data) decoding, pathfinding, map loading, sprite/tile rendering, movie playback (FFmpeg), MIDI device support, and the C-to-Lua binding surface. The C++ layer exposes a `TH` module to Lua.
- **Lua layer** (298 `.lua` files in `CorsixTH/Lua/`): All game logic — UI, hospitals, diseases, rooms, entities, humanoid actions, audio scheduling, configuration, savegame persistence, campaign management, and the main `App` class that drives the game loop.

**License:** MIT (CorsixTH itself). Bundled libraries carry additional licenses: Lua 5.5 (MIT), SDL2/SDL2\_mixer (zlib), FreeType2 (FreeType License or GPLv2), FFmpeg (GNU LGPL 2.1), libpng (PNG Reference Library License), zlib (zlib license).

---

## 2. Build System

The root `CMakeLists.txt` requires **CMake 3.14** and declares project `CorsixTH_Top_Level`. It adds four sub-directories conditionally:

| Sub-directory | Condition | Description |
|---|---|---|
| `libs/` | Always | Vendored support libraries (RncLib, WhereamiLib) |
| `CorsixTH/` | `BUILD_CORSIXTH ON` | Main game executable + static library |
| `AnimView/` | `BUILD_ANIMVIEW ON` | Standalone animation/sprite viewer tool |
| `tools/` | `BUILD_TOOLS ON` | CLI tools (rnc\_decode) |

The main game target is built as a `CorsixTH_lib` static library linked into the `CorsixTH` executable (macOS: `.app` bundle; Windows: uses `.rc` resource file; Linux: plain ELF).

---

## 3. CMake Options

| Option | Default | Description / Requires |
|---|---|---|
| `BUILD_CORSIXTH` | ON | Build the main game |
| `WITH_MOVIES` | ON | In-game FMV support; requires FFmpeg |
| `WITH_LUAJIT` | OFF | Use LuaJIT instead of stock Lua |
| `WITH_UPDATE_CHECK` | ON | Check for new releases online; requires libcurl |
| `WITH_MIDI_DEVICE` | ON | MIDI device output; requires RtMidi |
| `USE_SOURCE_DATADIRS` | OFF | Load resources from source tree (dev convenience); incompatible with `install` target |
| `ENABLE_UNIT_TESTS` | OFF | Build C++ unit test targets; fetches Catch2 via FetchContent |
| `BUILD_ANIMVIEW` | OFF | Build the AnimView sprite browser tool |
| `BUILD_TOOLS` | OFF | Build additional CLI tools (rnc\_decode) |
| `ENABLE_SANITIZERS` | OFF | Compile with ASan and UBSan (GCC/Clang only) |
| `WITH_TRACY` | OFF | Build with Tracy profiler instrumentation |
| `FETCH_SOUNDFONT` | OFF | Download FluidR3 GM soundfont at configure time |
| `FETCH_UNICODE_FONT` | OFF | Download GoNoto Unicode font at configure time |
| `SEARCH_LOCAL_DATADIRS` | (see CMake) | Search local data directories at runtime |
| `WITH_LUAROCKS` | OFF | Install required LuaRocks packages into the app bundle |

---

## 4. Existing CMake Presets

CMakePresets.json version: **3**. Arrays present: `configurePresets`, `buildPresets`, `testPresets`.

| Preset Name | Platform | Generator | Build Type | Key Features |
|---|---|---|---|---|
| `linux-dev` | Linux | Ninja | Debug | `USE_SOURCE_DATADIRS`, `ENABLE_UNIT_TESTS`, `ENABLE_SANITIZERS`, `BUILD_ANIMVIEW`, `BUILD_TOOLS`, `CMAKE_EXPORT_COMPILE_COMMANDS` — no vcpkg |
| `linux-dev-vcpkg` | Linux | Ninja | Debug | Same as `linux-dev` plus vcpkg toolchain file from `$VCPKG_ROOT` |
| `linux-tracy` | Linux | Ninja | RelWithDebInfo | vcpkg, `WITH_TRACY ON`, unit tests, no sanitizers |
| `win-dev` | Windows | Visual Studio 17 2022 | Debug | vcpkg, `USE_SOURCE_DATADIRS`, unit tests, AnimView, tools |
| `win-x64-rel` | Windows x64 | Visual Studio 17 2022 | RelWithDebInfo | vcpkg, `x64-windows-release` triplet, `FETCH_SOUNDFONT`, `FETCH_UNICODE_FONT` |
| `win-x86-rel` | Windows x86 | Visual Studio 17 2022 | RelWithDebInfo | vcpkg, `x86-windows` triplet, `FETCH_SOUNDFONT`, `FETCH_UNICODE_FONT` |
| `macos-arm64-rel` | macOS arm64 | Unix Makefiles | RelWithDebInfo | vcpkg, `arm64-osx-release` triplet, clang compilers |
| `macos-x64-rel` | macOS x64 | Unix Makefiles | RelWithDebInfo | vcpkg, `x64-osx-release` triplet, clang compilers |

### Gap Identified

No **minimal preset** exists for fast contributor iteration on macOS or Linux without vcpkg. The `linux-dev` preset is the closest but still enables sanitizers, all build extras, and requires Ninja. New contributors on macOS have no non-vcpkg preset at all. A `macos-dev` and a cross-platform `minimal` preset would significantly lower onboarding friction.

---

## 5. Required Dependencies

| Library | CMake Find | Purpose |
|---|---|---|
| SDL2 | `find_package(SDL2)` | Window management, rendering surface, input |
| SDL2\_mixer | `find_package(SDL2_mixer)` | Audio mixing and playback |
| Lua (or LuaJIT) | `find_package(Lua)` | Scripting runtime |
| FreeType2 | `find_package(Freetype)` | Font rendering |
| libpng | `find_package(PNG)` | PNG image loading |
| zlib | `find_package(ZLIB)` | Compression (also a libpng transitive dep) |

---

## 6. Optional Dependencies

| Library | Enabled By | Purpose |
|---|---|---|
| FFmpeg (avformat, avcodec, swscale, swresample, avutil) | `WITH_MOVIES ON` | In-game FMV movie playback |
| libcurl (HTTPS+SSL) | `WITH_UPDATE_CHECK ON` | Online version check |
| RtMidi | `WITH_MIDI_DEVICE ON` | MIDI hardware device output |
| Catch2 v3 | `ENABLE_UNIT_TESTS ON` | C++ unit testing (fetched via FetchContent or system) |
| Tracy | `WITH_TRACY ON` | Frame and CPU profiler instrumentation |

---

## 7. Source Layout

```
theme-hospital-remixed/
├── CMakeLists.txt          Root build; declares options, adds sub-dirs
├── CMakePresets.json       Preset definitions for configure/build/test
├── vcpkg.json              vcpkg manifest for Windows/macOS dependency management
├── vcpkg-configuration.json  vcpkg registry pin
├── Dockerfile.build        Docker-based Linux build environment
├── libs/                   Vendored C libraries (RncLib, WhereamiLib)
├── CorsixTH/
│   ├── Src/                C++ engine source (32 .cpp, 27 .h)
│   ├── Lua/                Lua game logic (298 .lua files)
│   │   ├── app.lua         Main App class — startup, config, data validation
│   │   ├── base_config.lua Default configuration values
│   │   ├── config_finder.lua Platform-specific config path discovery
│   │   ├── audio.lua       Audio scheduling and management
│   │   ├── diseases/       Disease definitions
│   │   ├── rooms/          Room behaviour definitions
│   │   ├── entities/       Entity classes (patients, staff, objects)
│   │   ├── humanoid_actions/ Humanoid AI action sequences
│   │   ├── objects/        Placeable game object definitions
│   │   ├── hospitals/      Hospital management logic
│   │   ├── dialogs/        UI dialog screens
│   │   └── languages/      Localisation string tables
│   ├── Bitmap/             Free replacement sprites (aux UI, fonts, flags)
│   ├── Campaigns/          Community-made campaign and map files
│   ├── Graphics/           Additional free graphics assets
│   ├── Levels/             Level data and mapping files
│   ├── CppTest/            C++ unit tests (Catch2)
│   └── SrcUnshared/        Platform-specific unshared source snippets
├── AnimView/               Standalone sprite/animation browser tool
├── SpriteEncoder/          CLI sprite encoding tool (Python + C++)
├── LevelEdit/              Java-based level editor
├── tools/                  Additional CLI tools (rnc_decode)
├── scripts/                Helper build/release scripts
├── ground_tiles/           Free replacement ground tile assets
├── CMake/                  Custom CMake find-modules and helpers
└── docs/                   Fork documentation (this audit and others)
```

---

## 8. Data Asset Handling

CorsixTH is an engine reimplementation — it requires the **original Theme Hospital game data** (a commercial product) to run. The engine does not include or distribute any original EA assets.

**What is validated at startup (`CorsixTH/Lua/app.lua`):**

- `App:checkInstallFolder()` (line 1414) probes a configured path for the presence of required game data files to determine whether it is a valid Theme Hospital installation.
- `App:isThemeHospitalPath()` (line 1399) performs the actual path check logic.
- On failure, an error message at line 1420 instructs the user to point the game at their Theme Hospital installation folder.
- `DATA/BUTTON01.DAT` (line 1525) is checked for corruption/integrity with an expected file size of 252,811 bytes.
- Line 1490 generates: `"Invalid Theme Hospital folder specified in config file, "` when the configured folder fails validation.
- Line 668 provides a fallback message for missing font configuration.

**What is required but NOT included:**
- Original Theme Hospital DATA/ directory (contains `.DAT`, `.TAB`, `.PAL` sprite/data archives)
- Original sound files
- Original FMV video files (for `WITH_MOVIES`)

**What IS included (free assets):**
- `CorsixTH/Bitmap/` — replacement UI sprites (aux_ui, bootstrap font, room build dialog icons, flags)
- `CorsixTH/Campaigns/` — community-contributed campaign and map files
- `CorsixTH/Graphics/` — additional free replacement graphics
- `ground_tiles/` — free ground tile replacements
- Soundfont (FluidR3 GM) and GoNoto Unicode font downloadable at configure time via `FETCH_SOUNDFONT` / `FETCH_UNICODE_FONT`

---

## 9. Data Validation Line Numbers

These line numbers in `/Users/luisenramos/Documents/theme-hospital-remixed/CorsixTH/Lua/app.lua` are needed by Task 4 (improve missing-data diagnostics):

| Symbol / String | Line |
|---|---|
| `self:checkInstallFolder()` call site | 135 |
| Font missing fallback message | 668 |
| `App:isThemeHospitalPath(path)` function definition | 1399 |
| `App:checkInstallFolder()` function definition | 1414 |
| "Please make sure that you point the game to" message | 1420 |
| Directory scan calling `isThemeHospitalPath` | 1459 |
| "Invalid Theme Hospital folder specified in config file" | 1490 |
| `check_corrupt("DATA/BUTTON01.DAT", 252811)` | 1525 |

---

## 10. Risk Table

| Risk | Severity | Notes |
|---|---|---|
| Commercial asset bundling | Critical | Original Theme Hospital data is copyrighted by EA. The fork must never include, bundle, or provide download links for the original DATA/ files. Any installer or launcher must require users to supply their own legal copy. |
| Upstream divergence | Medium | CorsixTH upstream is actively maintained. Periodic merges from upstream will be required to avoid long-term divergence. The fork should maintain a clean merge history against upstream/master. |
| Dependency availability | Medium | vcpkg is required for Windows and macOS release builds. Contributors without vcpkg set up cannot use the release presets. Linux non-vcpkg dev builds work, but macOS/Windows developers must install vcpkg and set `VCPKG_ROOT`. |

---

## 11. Recommended First Changes

1. **Add minimal CMake presets** (Task 3) — Add `macos-dev` and `linux-minimal` presets that use system packages, skip sanitizers, skip AnimView/tools, and skip Tracy. This removes the vcpkg hard requirement for first-time macOS contributors.

2. **Create development setup documentation** (Task 4) — A `docs/dev-setup.md` covering macOS/Linux/Windows paths, vcpkg setup, the `USE_SOURCE_DATADIRS` flag, and where to obtain a legal copy of Theme Hospital data.

3. **Improve missing-data error messages** (Task 5) — The current error at `app.lua:1490` is terse. Expanding it to name the specific missing files and link to a setup guide reduces new-contributor friction significantly.
