#!/bin/bash
set -e

echo "🛸 Đang cài đặt cấu hình & giao diện Xenostium..."

# 1. Cài đặt cấu hình Hyprland, Fish, Kitty, Fcitx5, Fastfetch
mkdir -p ~/.config
cp -rf .config/* ~/.config/

# 2. Tự động tìm thư mục Quickshell của hệ thống và áp dụng giao diện Xenostium
TARGET_DIR=$(find ~/.local/share/serpantinum/versions -maxdepth 2 -type d -name "src" 2>/dev/null | head -n 1)
if [ -n "$TARGET_DIR" ]; then
    chmod -R u+w "$TARGET_DIR" 2>/dev/null || true
    cp -rf src/* "$TARGET_DIR/"
    echo "✅ Đã cập nhật giao diện Xenostium vào: $TARGET_DIR"
else
    echo "⚠️ Không tìm thấy thư mục Serpantinum gốc. Hãy cài đặt nền tảng trước khi chạy script này."
fi

# 3. Xóa cache QML và nạp lại cấu hình Hyprland
rm -rf ~/.cache/quickshell/*
hyprctl reload 2>/dev/null || true

echo "🎉 Hoàn tất cài đặt Xenostium! Khởi động lại thanh bar hoặc reboot để trải nghiệm."
