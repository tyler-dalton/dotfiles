
#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMIT="$(cat "$SCRIPT_DIR/upstream-version")"
REPO="https://github.com/matinlotfali/KDE-Rounded-Corners.git"
EXPECTED_KWIN="6.6.7"

if [[ $EUID -eq 0 ]]; then
    echo "Run this script as a regular user."
    exit 1
fi

KWIN_VERSION="$(kwin_wayland --version 2>/dev/null | awk 'NR==1 {print $NF}')"

if [[ "$KWIN_VERSION" != "$EXPECTED_KWIN" ]]; then
    echo "Untested KWin version: $KWIN_VERSION"
    echo "Validated version: $EXPECTED_KWIN"
    echo "Review upstream compatibility before proceeding."
    exit 1
fi

sudo apt-get install \
    git \
    cmake \
    g++ \
    extra-cmake-modules \
    kwin-dev \
    qt6-base-private-dev \
    qt6-base-dev-tools \
    libkf6kcmutils-dev \
    libdrm-dev

BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT

git clone "$REPO" "$BUILD_DIR/source"

cd "$BUILD_DIR/source"
git checkout --detach "$COMMIT"

cmake -S . -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=/usr

cmake --build build -j "$(nproc)"

sudo cmake --install build

echo "Rounded Corners installed successfully."
echo "Log out and back in if the effect is unavailable."
