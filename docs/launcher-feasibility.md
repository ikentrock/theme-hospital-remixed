# Launcher Feasibility Note

**Date:** 2026-06-04
**Status:** Assessment only — no launcher is built yet.

## Options Considered

### Option A: No Launcher (improve the native game's setup screen)

Improve the existing Lua first-run setup screen inside the game itself.

**Pros:**
- Single binary to ship and maintain
- No Rust/Node.js/Electron build dependency
- Native game already has config editing, resolution, and language selection in Lua
- Zero distribution complexity

**Cons:**
- SDL2 dialogs are less polished than a native OS window
- Asset validation feedback is limited
- Save-game management from outside the game is not possible

**Best when:** The native game's Lua UI is sufficient for first-run setup.

---

### Option B: Tauri Launcher (Rust + React + TypeScript + Vite)

A small Tauri application that configures the native binary and launches it.

**Pros:**
- Very small binary (~5–10 MB) — uses OS WebView (WKWebView on macOS, WebView2 on Windows, WebKitGTK on Linux)
- React + TypeScript + Vite: modern, familiar frontend stack
- Can validate assets, manage save backups, edit config files
- Feels like a native app (no visible Electron/Chromium)
- Rust backend: memory-safe, fast startup

**Cons:**
- Adds Rust toolchain as a developer dependency
- WebKitGTK on Linux can be absent on minimal distros
- Cross-platform WebView behavior can have subtle inconsistencies
- Second binary to distribute alongside the game

**Best when:** You want a polished first-run flow and are comfortable with Rust.

---

### Option C: Electron Launcher (Node.js + React + TypeScript)

Same concept as Tauri but using Electron instead.

**Pros:**
- Largest ecosystem and documentation
- No Rust required — pure Node.js + React
- Identical dev experience to web development

**Cons:**
- ~150 MB distribution size (ships full Chromium runtime)
- ~200 MB RAM at idle
- Noticeably slower startup than Tauri

**Best when:** Team is more comfortable with Node.js than Rust, and
binary size is not a concern.

---

### Option D: Native C++ Setup Screen

Add a first-run setup dialog directly into the CorsixTH C++ layer.

**Pros:**
- Single binary, no additional runtime
- Deepest integration with the game
- Same dependency chain as the game itself

**Cons:**
- Building dialogs and forms in SDL2 is significantly more complex than HTML/CSS
- Mixes engine and configuration concerns
- Makes upstream CorsixTH merges harder
- High implementation cost for modest UX gain

**Best when:** No separate binary is acceptable and you have time to build SDL2 UI.

---

## Recommendation

**Start with Option A.** The existing Lua UI inside CorsixTH already handles
first-run setup, asset path selection, language, resolution, and settings.
Improving its error messages and first-run flow (Phase 3–4 of the spec) should
be the first investment.

**If a launcher becomes necessary**, prefer **Option B (Tauri)**. It produces a
small binary, uses a familiar web stack for the UI layer, and avoids Electron bloat.

### Prerequisites before building a launcher

Do not build a launcher until:
1. Native game first-run experience has been improved (Phase 3–4)
2. A specific gap exists that Lua UI cannot address
3. Desktop builds are reproducible on all three target platforms
4. The team has confirmed Rust toolchain availability

### Launcher scope (if built)

A launcher should:
- Detect and validate Theme Hospital data folders
- Edit the CorsixTH config file
- Manage save-game backups
- Select language, resolution, and fullscreen mode
- Launch the native binary
- Display the native binary's log output

A launcher must not:
- Bundle commercial Theme Hospital assets
- Re-implement any game logic
- Be required to run the game
- Obscure errors from the native executable

### Directory layout (if built)

```
launcher/
  package.json
  vite.config.ts
  src/
    App.tsx
    components/
      AssetPicker.tsx
      SaveManager.tsx
      LaunchButton.tsx
  src-tauri/
    Cargo.toml
    src/
      main.rs
      commands/
        launch.rs
        config.rs
        validate.rs
  README.md
```
