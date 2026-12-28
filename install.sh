#!/bin/bash
echo "🛸 Đang cài đặt chính thức Xenostium..."
mkdir -p ~/.config ~/.local/bin
cp -rf .config/* ~/.config/
cp -rf bin/* ~/.local/bin/ 2>/dev/null
chmod +x ~/.local/bin/* 2>/dev/null
rm -rf ~/.cache/quickshell/*
echo "✅ Cài đặt Xenostium hoàn tất!"
