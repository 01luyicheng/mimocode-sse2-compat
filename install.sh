#!/bin/bash
# MiMo Code SSE2 兼容版安装脚本
# 自动下载官方二进制并配置启动脚本

set -e

echo "=== MiMo Code SSE2 兼容版安装脚本 ==="
echo ""

# 检查是否为 x86-64 架构
ARCH=$(uname -m)
if [ "$ARCH" != "x86_64" ]; then
    echo "错误：本脚本仅支持 x86-64 架构"
    exit 1
fi

# 检查操作系统
OS=$(uname -s)
if [ "$OS" != "Linux" ]; then
    echo "错误：本脚本仅支持 Linux"
    exit 1
fi

# 创建安装目录
INSTALL_DIR="$HOME/.local/share/mimocode-sse2"
mkdir -p "$INSTALL_DIR"

echo "安装目录：$INSTALL_DIR"
echo ""

# 下载官方 baseline 版本
echo "正在下载 MiMo Code baseline 版本..."
cd "$INSTALL_DIR"

# 获取最新版本号
LATEST_VERSION=$(curl -fsSL https://api.github.com/repos/XiaomiMiMo/MiMo-Code/releases/latest | grep -o '"tag_name": *"[^"]*"' | cut -d'"' -f4)

if [ -z "$LATEST_VERSION" ]; then
    echo "警告：无法获取最新版本，使用 v0.1.3"
    LATEST_VERSION="v0.1.3"
fi

echo "最新版本：$LATEST_VERSION"

# 下载二进制
DOWNLOAD_URL="https://github.com/XiaomiMiMo/MiMo-Code/releases/download/$LATEST_VERSION/mimocode-linux-x64-baseline.tar.gz"
curl -fsSL -o mimocode.tar.gz "$DOWNLOAD_URL"

# 解压
tar -xzf mimocode.tar.gz
rm mimocode.tar.gz

# 下载启动脚本
echo ""
echo "正在配置启动脚本..."
curl -fsSL -o mimo.sh https://raw.githubusercontent.com/01luyicheng/mimocode-sse2-compat/main/mimo.sh
chmod +x mimo.sh

# 创建符号链接到 ~/.local/bin
mkdir -p "$HOME/.local/bin"
ln -sf "$INSTALL_DIR/mimo.sh" "$HOME/.local/bin/mimo"

# 检查 QEMU
echo ""
if command -v qemu-x86_64 &> /dev/null; then
    echo "✓ QEMU 用户态模拟已安装"
else
    echo "⚠ 未检测到 QEMU 用户态模拟"
    echo "  如果你的 CPU 不支持 SSE 4.2，请安装："
    echo "  sudo apt install qemu-user"
fi

# 检查 PATH
echo ""
if [[ ":$PATH:" == *":$HOME/.local/bin:"* ]]; then
    echo "✓ ~/.local/bin 已在 PATH 中"
else
    echo "⚠ ~/.local/bin 不在 PATH 中"
    echo "  请将以下行添加到 ~/.bashrc 或 ~/.zshrc："
    echo '  export PATH="$HOME/.local/bin:$PATH"'
fi

echo ""
echo "=== 安装完成 ==="
echo ""
echo "运行方式：mimo"
echo ""
echo "检查 CPU 兼容性：grep sse4_2 /proc/cpuinfo"
