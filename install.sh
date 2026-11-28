#!/usr/bin/env bash
# 把 make-dmg 链接到 PATH（默认 ~/.local/bin，不需要 sudo）。
#   ./install.sh [目标目录]
# 不想链接也可以直接用完整路径运行 make-dmg。
set -euo pipefail
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-$HOME/.local/bin}"

chmod +x "$KIT_DIR/make-dmg" "$KIT_DIR"/lib/*.sh
mkdir -p "$TARGET"
ln -sf "$KIT_DIR/make-dmg" "$TARGET/make-dmg"
echo "已链接：$TARGET/make-dmg"
case ":$PATH:" in
  *":$TARGET:"*) ;;
  *) echo "提示：$TARGET 不在 PATH 里，请加到 ~/.zshrc：export PATH=\"$TARGET:\$PATH\"" ;;
esac
[[ -d "$KIT_DIR/lib/vendor/dmgbuild" ]] || echo "提示：尚未内置 dmgbuild，可运行 lib/vendor-dmgbuild.sh（联网一次）；不运行则首次打包时自动安装。"
