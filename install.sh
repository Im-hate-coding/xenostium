#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/install/install.sh" "$@"

if [ -d "$SCRIPT_DIR/.config" ]; then
    mkdir -p ~/.config
    cp -rf "$SCRIPT_DIR/.config/"* ~/.config/
fi

# Tự động liên kết đường dẫn Xenostium để shader & ngôn ngữ luôn hoạt động chuẩn xác
LATEST_VER_SRC=$(find ~/.local/share/serpantinum/versions -maxdepth 2 -type d -name "src" 2>/dev/null | head -n 1)
if [ -n "$LATEST_VER_SRC" ]; then
    mkdir -p ~/.local/share/xenostium
    ln -sfn "$LATEST_VER_SRC" ~/.local/share/xenostium/src
fi
