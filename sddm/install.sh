#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES="$(dirname "$SCRIPT_DIR")"
THEME_DIR="/usr/share/sddm/themes/silent"
FONT_DIR="/usr/local/share/fonts/silent"
UPSTREAM="https://github.com/uiriansan/SilentSDDM.git"
VERSION="$(cat "$SCRIPT_DIR/upstream-version")"
USERNAME="$(id -un)"
WALLPAPER="$DOTFILES/wallpapers/.local/share/wallpapers/personal/color/atlas.png"
AVATAR="$DOTFILES/kde/.face"

if [[ "$EUID" -eq 0 ]]; then
    echo "Run as your normal user, not root."
    exit 1
fi

echo "Checking dependencies..."

for cmd in git rsync fc-cache sudo sddm-greeter-qt6; do
    command -v "$cmd" >/dev/null || {
        echo "Missing dependency: $cmd"
        exit 1
    }
done

for asset in "$WALLPAPER" "$AVATAR"; do
    [[ -f "$asset" ]] || {
        echo "Missing asset: $asset"
        exit 1
    }
done

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

echo "Downloading pinned SilentSDDM version..."

git clone "$UPSTREAM" "$WORK_DIR/silent"
git -C "$WORK_DIR/silent" checkout --detach "$VERSION"

sudo -v

BACKUP="$HOME/backups/kde/sddm-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"

echo "Backing up existing configuration..."

sudo cp -a /etc/sddm.conf.d "$BACKUP/"

if [[ -f /etc/sddm.conf ]]; then
    sudo cp -a /etc/sddm.conf "$BACKUP/"
fi

if [[ -d "$THEME_DIR" ]]; then
    sudo cp -a "$THEME_DIR" "$BACKUP/"
fi

if [[ -f "/usr/share/sddm/faces/$USERNAME.face.icon" ]]; then
    sudo cp -a "/usr/share/sddm/faces/$USERNAME.face.icon" "$BACKUP/"
fi

echo "Installing SilentSDDM..."

sudo mkdir -p "$THEME_DIR"

sudo rsync -a \
    --chown=root:root \
    --exclude='.git/' \
    --exclude='.gitignore' \
    --exclude='*.sh' \
    "$WORK_DIR/silent/" "$THEME_DIR/"

echo "Installing fonts..."

sudo mkdir -p "$FONT_DIR"

sudo cp -r \
    "$WORK_DIR/silent/fonts/redhat" \
    "$WORK_DIR/silent/fonts/redhat-vf" \
    "$FONT_DIR/"

sudo fc-cache -f

echo "Applying Tokyo Night customizations..."

sudo install -m 644 \
    "$SCRIPT_DIR/configs/tokyo-night.conf" \
    "$THEME_DIR/configs/tokyo-night.conf"

sudo install -m 644 \
    "$SCRIPT_DIR/components/UserSelector.qml" \
    "$THEME_DIR/components/UserSelector.qml"

sudo install -m 644 \
    "$SCRIPT_DIR/metadata.desktop" \
    "$THEME_DIR/metadata.desktop"

echo "Installing Atlas wallpaper..."

sudo install -m 644 "$WALLPAPER" \
    "$THEME_DIR/backgrounds/atlas.png"

echo "Installing user avatar..."

sudo mkdir -p /usr/share/sddm/faces

sudo install -m 644 "$AVATAR" \
    "/usr/share/sddm/faces/$USERNAME.face.icon"

sudo chmod -R go-w "$THEME_DIR" "$FONT_DIR"

echo "Verifying permissions..."

sudo -u sddm test -r "$THEME_DIR/Main.qml"
sudo -u sddm test -r "$THEME_DIR/configs/tokyo-night.conf"
sudo -u sddm test -r "$THEME_DIR/backgrounds/atlas.png"
sudo -u sddm test -r "/usr/share/sddm/faces/$USERNAME.face.icon"

echo "Activating SilentSDDM..."

sudo install -m 644 \
    "$SCRIPT_DIR/zz-silent.conf" \
    /etc/sddm.conf.d/zz-silent.conf

echo "Installation complete."
echo "Backup: $BACKUP"
echo "Reboot when ready. SDDM has not been restarted."
