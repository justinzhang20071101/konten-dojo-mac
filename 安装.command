#!/bin/bash
# 魂天道场 Mac 版安装脚本：所有内容都装在本文件夹内，不改动系统 Python。
set -euo pipefail
cd "$(dirname "$0")"
trap 'echo; echo "安装没有完成，请查看上面的报错。"; read -r -p "按回车键关闭..." _ || true' ERR

if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
  echo "此脚本只支持 Apple 芯片（M 系列）的 Mac。"; exit 1
fi

export UV_CACHE_DIR="$PWD/.runtime/cache"
export UV_PYTHON_INSTALL_DIR="$PWD/.runtime/python"
UV="$PWD/.runtime/uv"
mkdir -p .runtime weights

if [ ! -x "$UV" ]; then
  echo "[1/4] 下载 uv（Python 环境管理工具）..."
  NAME=uv-aarch64-apple-darwin
  URL="https://github.com/astral-sh/uv/releases/latest/download/$NAME.tar.gz"
  curl -fL --retry 3 -o ".runtime/$NAME.tar.gz" "$URL"
  curl -fsSL --retry 3 -o ".runtime/$NAME.tar.gz.sha256" "$URL.sha256"
  WANT=$(awk '{print $1}' ".runtime/$NAME.tar.gz.sha256")
  echo "$WANT  .runtime/$NAME.tar.gz" | shasum -a 256 -c -
  tar -xzf ".runtime/$NAME.tar.gz" -C .runtime --strip-components 1
fi

echo "[2/4] 准备 Python 3.12..."
# 环境里记录了绝对路径，文件夹移动过就要重建。
if ! .venv/bin/python -c "" 2>/dev/null || ! grep -qF "home = $PWD/.runtime/python/" .venv/pyvenv.cfg 2>/dev/null; then
  rm -rf .venv .runtime/python
  "$UV" venv --python 3.12 --managed-python .venv
fi

echo "[3/4] 安装依赖..."
"$UV" pip install --python .venv/bin/python -r requirements.txt

echo "[4/4] 下载 Mortal-S42 权重（约 44 MB）..."
W=weights/s42-inference.pth
SHA=e5f6955b6f19007fd65315e53291b36994493046bc118b991b959e9dc596d660
if [ ! -f "$W" ]; then
  REL=haor/Mortal-S42/resolve/main/weights/s42-inference.pth
  curl -fL --retry 3 -o "$W.part" "https://huggingface.co/$REL" \
    || curl -fL --retry 3 -o "$W.part" "https://hf-mirror.com/$REL"
  echo "$SHA  $W.part" | shasum -a 256 -c -
  mv "$W.part" "$W"
fi

echo; echo "安装完成。以后双击「启动魂天道场.command」即可。"
