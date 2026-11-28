#!/usr/bin/env bash
# 在 dmgkit/.venv 里安装 dmgbuild（只需联网一次，不用 sudo，不动系统 Python）。
set -euo pipefail
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV="$KIT_DIR/.venv"

if [[ -x "$VENV/bin/dmgbuild" ]]; then
  echo "dmgbuild 已安装：$VENV"
  exit 0
fi
PYTHON="${PYTHON:-python3}"
command -v "$PYTHON" >/dev/null 2>&1 || { echo "错误：找不到 $PYTHON" >&2; exit 2; }
"$PYTHON" -m venv "$VENV"
"$VENV/bin/python" -m pip install --disable-pip-version-check dmgbuild
echo "完成：$VENV/bin/dmgbuild"
