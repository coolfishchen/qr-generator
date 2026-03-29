#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST_DIR="$HOME/.local/bin"

mkdir -p "$DEST_DIR"
ln -sf "$SCRIPT_DIR/qr" "$DEST_DIR/qr"

echo "已安装 qr 命令到 $DEST_DIR/qr"
echo ""
echo "请确保 $DEST_DIR 在你的 PATH 中。"
echo "添加以下内容到你的 ~/.zshrc 或 ~/.bashrc："
echo ""
echo "    export PATH=\"\$HOME/.local/bin:\$PATH\""
echo ""