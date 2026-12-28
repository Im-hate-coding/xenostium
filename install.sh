#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/install/install.sh" "$@"

if [ -d "$SCRIPT_DIR/.config" ]; then
    mkdir -p ~/.config
    cp -rf "$SCRIPT_DIR/.config/"* ~/.config/
fi
