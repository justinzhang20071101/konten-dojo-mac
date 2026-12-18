#!/bin/bash
cd "$(dirname "$0")" || exit 1
printf '\033]0;魂天道场\007'

if ! .venv/bin/python -c "" 2>/dev/null || [ ! -f weights/s42-inference.pth ] \
  || ! grep -qF "home = $PWD/.runtime/python/" .venv/pyvenv.cfg; then
  echo "第一次在这个文件夹里运行，先自动安装（需要联网）..."
  ./安装.command || exit 1
fi
if nc -z 127.0.0.1 8765 >/dev/null 2>&1; then
  echo "端口 8765 已被占用，道场可能已经在运行：http://127.0.0.1:8765"
  read -r -p "按回车键关闭..." _
  exit 1
fi

# 默认用 Apple GPU。想改用 CPU，把下一行开头的 # 去掉。
# export MORTAL_DEVICE=cpu
.venv/bin/python server.py --open
read -r -p "道场已停止，按回车键关闭..." _
