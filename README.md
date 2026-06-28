# MiMo Code SSE2 Compatible

让 MiMo Code（小米 AI 代码编辑器）能够在不支持 SSE 4.2 / AVX2 的老旧 x86-64 CPU 上运行。

## 背景

官方的 MiMo Code 基于 Bun 运行时，而 Bun 最低要求 SSE 4.2 指令集（Intel 1代酷睿 / AMD Bulldozer 及以上）。如果你的 CPU 更老（比如 Core 2 Duo、老款 Atom 等），就会遇到 `Illegal instruction` 错误。

本项目提供了在老 CPU 上运行 MiMo Code 的解决方案。

## 方案

### 方案一：QEMU 用户态模拟（推荐，立即可用）

使用 QEMU 用户态模拟来运行官方二进制，功能完整，性能略有损失。

**安装步骤：**

1. 安装 QEMU 用户态模拟：
```bash
sudo apt install qemu-user
```

2. 下载官方 baseline 版本：
```bash
curl -fsSL https://github.com/XiaomiMiMo/MiMo-Code/releases/latest/download/mimocode-linux-x64-baseline.tar.gz | tar xz
```

3. 使用我们的启动脚本运行：
```bash
./mimo.sh
```

### 方案二：Node.js 原生版本（开发中）

将 MiMo Code 移植到 Node.js 运行时，原生支持 SSE2 CPU，性能更好。

目前正在开发中，敬请期待。

## CPU 兼容性检查

运行以下命令检查你的 CPU 是否支持 SSE 4.2：
```bash
grep -q sse4_2 /proc/cpuinfo && echo "支持 SSE 4.2，可以直接运行官方版本" || echo "不支持 SSE 4.2，需要使用本项目"
```

## 系统要求

- 操作系统：Linux（Ubuntu 20.04+ / Debian 11+ 等）
- CPU：x86-64 架构，支持 SSE2（基本上所有 64 位 CPU 都支持）
- 内存：至少 2GB RAM

## 相关链接

- [MiMo Code 官方仓库](https://github.com/XiaomiMiMo/MiMo-Code)
- [Bun 官方网站](https://bun.sh/)

## 许可证

MIT License
