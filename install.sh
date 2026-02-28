#!/usr/bin/env bash
# Build and install text-from-file plugin for the current user.
# Run from the repository root: ./install.sh

set -e

PLUGIN_NAME="text-from-file"
SO="build/${PLUGIN_NAME}.so"

# Ensure build dependencies are present
if ! pkg-config --exists libobs 2>/dev/null; then
  echo "libobs-dev not found. Installing..."
  sudo apt-get install -y libobs-dev
fi

# Build if the binary is missing or sources are newer than it
if [ ! -f "$SO" ] || [ -n "$(find . -name '*.c' -o -name '*.h' -newer "$SO" 2>/dev/null)" ]; then
  echo "Building ..."
  cmake -B build -S . -DCMAKE_BUILD_TYPE=RelWithDebInfo
  cmake --build build
fi

PLUGIN_DIR="${HOME}/.config/obs-studio/plugins/${PLUGIN_NAME}"

echo "Installing to ${PLUGIN_DIR} ..."

mkdir -p "${PLUGIN_DIR}/bin/64bit"
cp "$SO" "${PLUGIN_DIR}/bin/64bit/${PLUGIN_NAME}.so"

mkdir -p "${PLUGIN_DIR}/data/locale"
cp -r data/locale/. "${PLUGIN_DIR}/data/locale/"
cp data/text_default.effect "${PLUGIN_DIR}/data/"

echo "Done. Restart OBS to load the plugin."
echo ""
echo "Expected layout:"
echo "  ${PLUGIN_DIR}/bin/64bit/${PLUGIN_NAME}.so"
echo "  ${PLUGIN_DIR}/data/text_default.effect"
echo "  ${PLUGIN_DIR}/data/locale/en-US.ini"
