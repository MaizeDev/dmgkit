#!/usr/bin/env bash
# 把 dmgbuild 及其依赖（纯 Python）下载到 lib/vendor/，之后 make-dmg 完全免联网。
# 只需运行一次（联网）；lib/vendor/ 建议提交进仓库，换电脑 clone 下来直接能用。
set -euo pipefail
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDOR="$KIT_DIR/lib/vendor"
PYTHON="${PYTHON:-python3}"

rm -rf "$VENDOR"
mkdir -p "$VENDOR"
"$PYTHON" -m pip install --disable-pip-version-check --no-compile --target "$VENDOR" dmgbuild
rm -rf "$VENDOR/bin"

if ! PYTHONPATH="$VENDOR" "$PYTHON" -m dmgbuild --help >/dev/null 2>&1; then
  rm -rf "$VENDOR"
  echo "错误：dmgbuild 无法以 python -m 方式运行，已清理 lib/vendor（make-dmg 会退回 .venv 方案）" >&2
  exit 1
fi
echo "完成：$VENDOR"
