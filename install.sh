#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🛸 Đang bắt đầu cài đặt trọn gói Xenostium..."

# 1. Cài đặt các gói hệ thống & công cụ cần thiết trên Arch Linux
echo "📦 Đang cài đặt các gói phụ thuộc..."
sudo pacman -Syu --needed --noconfirm \
    git base-devel curl jq socat \
    hyprland kitty fish fastfetch starship \
    grim slurp wl-clipboard brightnessctl playerctl \
    pipewire pipewire-pulse wireplumber pamixer \
    ttf-jetbrains-mono-nerd noto-fonts-emoji \
    qt6-base qt6-declarative qt6-5compat qt6-shadertools qt6-svg qt6-imageformats \
    python-pillow imagemagick \
    fcitx5 fcitx5-unikey fcitx5-configtool

# 2. Cài đặt bộ lõi điều khiển hệ thống (nếu máy chưa có)
if ! command -v serpantinum &> /dev/null && [ ! -f "$HOME/.local/bin/serpantinum" ]; then
    echo "⚙️ Đang xây dựng bộ lõi điều khiển hệ thống..."
    curl -fsSL https://serpantinum.dev | bash
fi

# Đảm bảo ~/.local/bin nằm trong PATH của Bash và Fish
mkdir -p ~/.local/bin
if ! grep -q '.local/bin' ~/.bashrc 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
fi
fish -c "fish_add_path ~/.local/bin" 2>/dev/null || true

# 3. Áp dụng toàn bộ cấu hình Hyprland, Terminal, Fastfetch & Bộ gõ của Xenostium
echo "🎨 Đang cài đặt cấu hình dotfiles Xenostium..."
mkdir -p ~/.config
cp -rf .config/* ~/.config/

# Đảm bảo autostart.lua gọi qua lệnh chuẩn để nhận đủ biến môi trường & phím tắt
sed -i 's|quickshell -p [^"]*|serpantinum launch start|g' ~/.config/hypr/config/autostart.lua

# 4. Chép đè toàn bộ giao diện, logo UFO và bản sắc Xenostium vào hệ thống
echo "🛸 Đang áp dụng giao diện Xenostium..."
TARGET_DIR=$(find ~/.local/share/serpantinum/versions -maxdepth 2 -type d -name "src" 2>/dev/null | head -n 1)

if [ -n "$TARGET_DIR" ]; then
    chmod -R u+w "$TARGET_DIR" 2>/dev/null || true
    cp -rf src/* "$TARGET_DIR/"
else
    mkdir -p ~/.local/share/xenostium/src
    cp -rf src/* ~/.local/share/xenostium/src/
fi

# 5. Xóa cache QML và nạp lại cấu hình Hyprland
rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true

echo "✅ Cài đặt Xenostium hoàn tất 100%! Hãy khởi động lại (reboot) để trải nghiệm."
