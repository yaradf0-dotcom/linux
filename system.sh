#!/usr/bin/env bash

tmpfile=$(mktemp)

SYS=$(uname -srm)
VER=$(grep PRETTY /etc/os-release | cut -d= -f2 | tr -d '"')
CPU=$(lscpu | grep 'Model name' | cut -d: -f2 | xargs)
CORE=$(nproc)
MEM=$(free -h | awk '/Mem/ {print $3 "/" $2}')
DISK=$(df -h / | awk 'NR==2 {print $3 "/" $2}')
IP=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $7}')
UP=$(uptime -p)

# ===== Docker 信息 =====
if command -v docker >/dev/null 2>&1; then
  DOCKER_STATUS=$(systemctl is-active docker 2>/dev/null || echo "unknown")
  DOCKER_VER=$(docker version --format '{{.Server.Version}}' 2>/dev/null)
  DOCKER_CONTAINERS=$(docker ps -q 2>/dev/null | wc -l)
  DOCKER_ALL=$(docker ps -aq 2>/dev/null | wc -l)
else
  DOCKER_STATUS="not installed"
  DOCKER_VER="-"
  DOCKER_CONTAINERS="0"
  DOCKER_ALL="0"
fi

cat > "$tmpfile" <<EOF
========== 系统概览 ==========
🖥️ 系统:   $SYS
📦 版本:   $VER
🧠 CPU:    $CPU
🧠 核心:   ${CORE} 核
🧠 内存:   $MEM
💾 磁盘:   $DISK
🌐 IP:     $IP
⏱️ 运行:   $UP

[🐳 Docker]
状态:   $DOCKER_STATUS
版本:   $DOCKER_VER
运行中: $DOCKER_CONTAINERS 个
容器总数: $DOCKER_ALL 个

==============================
EOF

clear
cat "$tmpfile"
rm -f "$tmpfile"
