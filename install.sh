#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🛸 Đang cài đặt độc lập Xenostium..."

# 1. Cài đặt toàn bộ gói hệ thống, font, bộ gõ và thư viện đồ họa Qt6
sudo pacman -Syu --needed --noconfirm \
    hyprland kitty fish fastfetch starship \
    grim slurp wl-clipboard brightnessctl playerctl \
    pipewire pipewire-pulse wireplumber pamixer \
    ttf-jetbrains-mono-nerd noto-fonts-emoji \
    qt6-base qt6-declarative qt6-5compat qt6-shadertools qt6-svg qt6-imageformats \
    python-pillow imagemagick jq socat \
    fcitx5 fcitx5-unikey fcitx5-configtool

# 2. Cài đặt Quickshell (nếu máy chưa có)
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

# 3. Cài đặt các file thực thi lõi & cấu hình
mkdir -p ~/.local/bin ~/.config ~/.local/share/xenostium/src
cp -rf bin/* ~/.local/bin/ 2>/dev/null || true
chmod +x ~/.local/bin/* 2>/dev/null || true
fish -c "fish_add_path ~/.local/bin" 2>/dev/null || true

cp -rf .config/* ~/.config/
cp -rf src/* ~/.local/share/xenostium/src/

# 4. Cấu hình Hyprland tự động khởi chạy giao diện Xenostium độc lập
sed -i 's|serpantinum launch start|quickshell -p ~/.local/share/xenostium/src/quickshell/Shell.qml|g' ~/.config/hypr/config/autostart.lua
sed -i 's|quickshell -p [^"]*|quickshell -p ~/.local/share/xenostium/src/quickshell/Shell.qml|g' ~/.config/hypr/config/autostart.lua

rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true

echo "✅ Cài đặt Xenostium hoàn tất! Khởi động lại Hyprland (hoặc reboot) để trải nghiệm."
