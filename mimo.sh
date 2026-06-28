#!/bin/bash
# MiMo Code 启动脚本
# 自动检测 CPU 指令集支持，选择最佳运行方式

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MIMO_BIN="$SCRIPT_DIR/mimo"

# 检查 mimo 二进制是否存在
if [ ! -f "$MIMO_BIN" ]; then
    echo "错误：找不到 mimo 二进制文件"
    echo "请先下载官方 baseline 版本："
    echo "  curl -fsSL https://github.com/XiaomiMiMo/MiMo-Code/releases/latest/download/mimocode-linux-x64-baseline.tar.gz | tar xz"
    exit 1
fi

# 检查 CPU 是否支持 SSE 4.2
supports_sse42() {
    grep -q sse4_2 /proc/cpuinfo 2>/dev/null
}

# 检查 qemu-x86_64 是否可用
has_qemu() {
    command -v qemu-x86_64 &> /dev/null
}

# 主逻辑
if supports_sse42; then
    # CPU 支持 SSE 4.2，直接运行
    exec "$MIMO_BIN" "$@"
else
    # CPU 不支持 SSE 4.2，尝试用 QEMU 运行
    echo "检测到 CPU 不支持 SSE 4.2，使用 QEMU 模拟运行..."
    
    if has_qemu; then
        exec qemu-x86_64 "$MIMO_BIN" "$@"
    else
        echo "错误：未找到 qemu-x86_64"
        echo "请先安装 QEMU 用户态模拟："
        echo "  sudo apt install qemu-user"
        exit 1
    fi
fi
