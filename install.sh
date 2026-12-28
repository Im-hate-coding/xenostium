#!/bin/bash
echo "🛸 Đang cài đặt cấu hình Xenostium..."
mkdir -p ~/.config
cp -r .config/* ~/.config/
echo "✅ Hoàn tất! Khởi động lại Hyprland hoặc reboot để áp dụng."
