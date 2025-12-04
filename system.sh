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
==============================
EOF

clear
cat "$tmpfile"
rm -f "$tmpfile"
