# Text from file (FreeType 2) — OBS Plugin

An OBS Studio source plugin based on the built-in `text-freetype2` plugin. It reads
text exclusively from a file and adds a **Custom text height** feature: when a fixed
height is set, only the last N lines of text are shown — the number of visible lines
is determined by how many fit within the specified height. This is useful for chat
overlays, scrolling feeds, and any scenario where you want to pin a fixed-size window
to the bottom of a text stream.

The plugin appears as **"Text from file (FreeType 2)"** in the OBS source list.

---

## Requirements

- OBS Studio 30.x
- `libobs-dev` — OBS development headers and library
- `libfreetype-dev` — FreeType 2
- `libfontconfig-dev` — Fontconfig (Linux only)
- CMake 3.16+
- GCC or Clang

### Install build dependencies

**Debian/Ubuntu**
```bash
sudo apt install cmake build-essential libobs-dev libfreetype-dev libfontconfig-dev
```

**Fedora/RHEL**
```bash
sudo dnf install cmake gcc obs-studio-devel freetype-devel fontconfig-devel
```

**Arch Linux**
```bash
sudo pacman -S cmake obs-studio freetype2 fontconfig
```

---

## Building and installing

The simplest way is to run the provided script from the repository root. It will
install missing build dependencies, build the plugin, and place all files in the
correct location for the current user:

```bash
./install.sh
```

To build manually:

```bash
cmake -B build -S . -DCMAKE_BUILD_TYPE=RelWithDebInfo
cmake --build build
```

The output is `build/text-from-file.so`.

---

## Installation

OBS requires **two things** for a plugin to work correctly:

1. The **binary** (`.so`) — loaded as a shared library.
2. The **data directory** — contains locale strings (UI labels) and the GLSL effect
   file used for rendering. Without it, UI text falls back to raw keys like
   `TextFromFileFT2` instead of `"Text from file (FreeType 2)"`.

OBS resolves the data directory from the location of the binary, so both must be
placed in the correct relative positions.

### User install — Linux (recommended, no root required)

The expected layout under `~/.config/obs-studio/plugins/text-from-file/` is:

```
text-from-file/
├── bin/
│   └── 64bit/
│       └── text-from-file.so
└── data/
    ├── text_default.effect
    └── locale/
        └── en-US.ini
```

```bash
PLUGIN_DIR=~/.config/obs-studio/plugins/text-from-file

mkdir -p "${PLUGIN_DIR}/bin/64bit"
mkdir -p "${PLUGIN_DIR}/data/locale"

cp build/text-from-file.so    "${PLUGIN_DIR}/bin/64bit/"
cp data/text_default.effect   "${PLUGIN_DIR}/data/"
cp data/locale/en-US.ini      "${PLUGIN_DIR}/data/locale/"
```

Restart OBS after installing.

---

### System-wide install — Linux (requires root)

```bash
sudo cp build/text-from-file.so \
        /usr/lib/x86_64-linux-gnu/obs-plugins/

sudo mkdir -p /usr/share/obs/obs-plugins/text-from-file/locale
sudo cp data/text_default.effect \
        /usr/share/obs/obs-plugins/text-from-file/
sudo cp data/locale/en-US.ini \
        /usr/share/obs/obs-plugins/text-from-file/locale/
```
