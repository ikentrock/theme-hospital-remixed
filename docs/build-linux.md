# Building on Linux

## Prerequisites

### Debian / Ubuntu

Minimal build:
```bash
sudo apt-get update
sudo apt-get install -y \
  cmake ninja-build \
  lua5.4 liblua5.4-dev \
  libfreetype-dev \
  libpng-dev \
  libsdl2-dev \
  libsdl2-mixer-dev \
  zlib1g-dev
```

Full build (optional, adds movies / update check / MIDI):
```bash
sudo apt-get install -y \
  libavcodec-dev libavformat-dev libavutil-dev libswscale-dev \
  libcurl4-openssl-dev \
  librtmidi-dev
```

### Arch Linux / Manjaro

Minimal:
```bash
sudo pacman -S cmake ninja lua freetype2 libpng sdl2 sdl2_mixer zlib
```

Full build (optional):
```bash
sudo pacman -S ffmpeg curl rtmidi
```

### Fedora

Minimal:
```bash
sudo dnf install cmake ninja-build lua-devel freetype-devel libpng-devel \
  SDL2-devel SDL2_mixer-devel zlib-devel
```

Full build (optional):
```bash
sudo dnf install ffmpeg libcurl-devel rtmidi-devel
```

## Configure and build

```bash
cmake --preset dev-minimal-debug
cmake --build --preset dev-minimal-debug
```

For the full developer build with sanitizers and tests:
```bash
cmake --preset linux-dev
cmake --build --preset linux-dev
ctest --preset linux-dev
```

## Run

```bash
./build/minimal-debug/CorsixTH/CorsixTH
```
