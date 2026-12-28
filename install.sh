#!/bin/bash
set -e

echo "🛸 Đang khởi chạy trình cài đặt độc lập Xenostium..."

# 1. Cài đặt đầy đủ các gói phụ thuộc trên Arch Linux
echo "📦 Đang cài đặt các gói phụ thuộc..."
sudo pacman -Syu --needed --noconfirm \
    hyprland kitty fish fastfetch starship \
    grim slurp wl-clipboard brightnessctl playerctl \
    pipewire pipewire-pulse wireplumber pamixer \
    ttf-jetbrains-mono-nerd noto-fonts-emoji \
    qt6-base qt6-declarative qt6-5compat qt6-shadertools qt6-svg qt6-imageformats \
    python-pillow imagemagick jq socat \
    fcitx5 fcitx5-unikey fcitx5-configtool

# 2. Cài đặt Quickshell (nếu chưa có)
if ! command -v quickshell &> /dev/null; then
    echo "⚙️ Đang cài đặt Quickshell..."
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

# 3. Cài đặt bộ lõi thực thi vào ~/.local/bin
echo "🔧 Đang cài đặt bộ lõi điều khiển Xenostium..."
mkdir -p ~/.local/bin
cp -rf bin/* ~/.local/bin/
chmod +x ~/.local/bin/*

# 4. Cài đặt cấu hình Hyprland, Terminal, Fastfetch & Bộ gõ
echo "🎨 Đang áp dụng cấu hình..."
mkdir -p ~/.config
cp -rf .config/* ~/.config/

# 5. Dựng cấu trúc thư mục phiên bản chuẩn để Quickshell nhận diện đúng đường dẫn shaders & languages
VER_NAME="xenostium-1.0.0"
BASE_SHARE="$HOME/.local/share/serpantinum"
STANDALONE_DIR="$BASE_SHARE/versions/$VER_NAME"

mkdir -p "$STANDALONE_DIR/src"
cp -rf src/* "$STANDALONE_DIR/src/"

# Tạo các file chỉ mục phiên bản mà serpantinum-core đọc khi khởi động
echo "$VER_NAME" > "$BASE_SHARE/current"
echo "$VER_NAME" > "$BASE_SHARE/current_version"
ln -sfn "$STANDALONE_DIR" "$BASE_SHARE/active"

# Đảm bảo autostart.lua gọi qua lệnh chuẩn serpantinum launch start (để cấp đủ biến môi trường)
sed -i 's|quickshell -p [^"]*|serpantinum launch start|g' ~/.config/hypr/config/autostart.lua

# 6. Xóa cache QML và nạp lại hệ thống
rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true

echo "✅ Hoàn tất cài đặt độc lập Xenostium! Hãy chạy 'serpantinum launch start' hoặc reboot."
