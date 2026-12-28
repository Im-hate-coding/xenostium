#!/bin/bash
set -e

echo "🛸 Đang khởi chạy trình cài đặt độc lập Xenostium..."

# 1. Cài đặt các gói phụ thuộc hệ thống trên Arch Linux
echo "📦 Đang kiểm tra và cài đặt các gói cần thiết..."
sudo pacman -Syu --needed --noconfirm \
    hyprland kitty fish fastfetch starship \
    grim slurp wl-clipboard brightnessctl playerctl \
    pipewire pipewire-pulse wireplumber pamixer \
    ttf-jetbrains-mono-nerd noto-fonts-emoji \
    qt6-base qt6-declarative qt6-5compat qt6-shadertools \
    fcitx5 fcitx5-unikey fcitx5-configtool

# 2. Kiểm tra và cài đặt Quickshell (nếu chưa có)
if ! command -v quickshell &> /dev/null; then
    echo "⚙️ Đang cài đặt Quickshell..."
    if command -v paru &> /dev/null; then
        paru -S --needed --noconfirm quickshell-git
    elif command -v yay &> /dev/null; then
        yay -S --needed --noconfirm quickshell-git
    else
        echo "⚠️ Chưa có AUR helper (paru/yay) để cài quickshell-git. Đang cài nhanh paru..."
        sudo pacman -S --needed --noconfirm base-devel git
        git clone https://archlinux.org /tmp/paru-bin
        (cd /tmp/paru-bin && makepkg -si --noconfirm)
        rm -rf /tmp/paru-bin
        paru -S --needed --noconfirm quickshell-git
    fi
fi

# 3. Cài đặt bộ thực thi lõi độc lập vào ~/.local/bin
echo "🔧 Đang cài đặt bộ lõi điều khiển Xenostium..."
mkdir -p ~/.local/bin
cp -rf bin/* ~/.local/bin/
chmod +x ~/.local/bin/*

# Đảm bảo ~/.local/bin nằm trong PATH
if ! grep -q '.local/bin' ~/.bashrc 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
fi

# 4. Cài đặt cấu hình Hyprland, Terminal, Fastfetch & Bộ gõ
echo "🎨 Đang áp dụng cấu hình giao diện..."
mkdir -p ~/.config
cp -rf .config/* ~/.config/

# 5. Dựng thư mục nguồn giao diện độc lập cho Quickshell
STANDALONE_DIR="$HOME/.local/share/serpantinum/versions/xenostium-1.0.0/src"
mkdir -p "$STANDALONE_DIR" ~/.local/share/serpantinum
echo "xenostium-1.0.0" > ~/.local/share/serpantinum/current_version
cp -rf src/* "$STANDALONE_DIR/"

# 6. Dọn dẹp cache và nạp lại hệ thống
rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true

echo "✅ Hoàn tất cài đặt độc lập Xenostium! Gõ 'Hyprland' (hoặc reboot) để bắt đầu sử dụng."
