#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🛸 Đang cài đặt độc lập Xenostium..."

sudo pacman -Syu --needed --noconfirm \
    hyprland kitty fish fastfetch starship \
    grim slurp wl-clipboard brightnessctl playerctl \
    pipewire pipewire-pulse wireplumber pamixer \
    ttf-jetbrains-mono-nerd noto-fonts-emoji \
    qt6-base qt6-declarative qt6-5compat qt6-shadertools qt6-svg qt6-imageformats \
    python-pillow imagemagick jq socat \
    fcitx5 fcitx5-unikey fcitx5-configtool

if ! command -v quickshell &> /dev/null; then
    if command -v paru &> /dev/null; then
        paru -S --needed --noconfirm quickshell-git
    elif command -v yay &> /dev/null; then
        yay -S --needed --noconfirm quickshell-git
    else
        sudo pacman -S --needed --noconfirm base-devel git
        git clone https://archlinux.org /tmp/paru-bin
        (cd /tmp/paru-bin && makepkg -si --noconfirm)
        rm -rf /tmp/paru-bin
        paru -S --needed --noconfirm quickshell-git
    fi
fi

mkdir -p ~/.local/bin ~/.config
cp -rf bin/* ~/.local/bin/ 2>/dev/null || true
chmod +x ~/.local/bin/* 2>/dev/null || true
fish -c "fish_add_path ~/.local/bin" 2>/dev/null || true

cp -rf .config/* ~/.config/

VER_NAME="xenostium-1.0.0"
BASE_SHARE="$HOME/.local/share/serpantinum"
STANDALONE_DIR="$BASE_SHARE/versions/$VER_NAME"
mkdir -p "$STANDALONE_DIR/src"
cp -rf src/* "$STANDALONE_DIR/src/"
echo "$VER_NAME" > "$BASE_SHARE/current"
echo "$VER_NAME" > "$BASE_SHARE/current_version"
ln -sfn "$STANDALONE_DIR" "$BASE_SHARE/active"

# Chạy trực tiếp bằng Quickshell độc lập
sed -i 's|serpantinum launch start|quickshell -p ~/.local/share/serpantinum/versions/xenostium-1.0.0/src/quickshell/Shell.qml|g' ~/.config/hypr/config/autostart.lua

rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true
echo "✅ Hoàn tất cài đặt Xenostium!"
