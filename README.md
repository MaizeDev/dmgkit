# dmgkit —— 任意 .app 一条命令打成 DMG

## 安装（一次）

```bash
./install.sh                  # 把 make-dmg 链到 ~/.local/bin（可选）
lib/vendor-dmgbuild.sh        # 把 dmgbuild 内置到 lib/vendor/（联网一次，之后免联网）
```

不运行第二条也能用：首次打包会自动把 dmgbuild 装进 `.venv`（需联网）。

## 使用

```bash
make-dmg /path/Typora.app                 # 默认输出到 ~/Downloads/Typora-<版本>.dmg
make-dmg Typora.app -v 1.9 -o ~/Desktop   # 指定版本号 / 输出目录
make-dmg Typora.app -s "MyName"           # 临时换签名（不改定稿背景）
make-dmg Typora.app --guide my.txt        # 换安装说明（可用 {{APP}} 占位）
```

版本号默认读 Info.plist。窗口版式、箭头、卡片都是定稿样式，对所有 app 通用。

## 目录说明

| 路径 | 作用 |
|---|---|
| `lib/assets/` | 定稿背景图（`background.tiff` 为实际使用，两张 PNG 为源图）。有它就不需要 swift |
| `lib/vendor/` | 内置的 dmgbuild（由 `vendor-dmgbuild.sh` 生成，建议提交进仓库） |
| `config.env` | 签名文字 / 字体 / 字号 / 字距（仅在重绘背景时生效） |
| `lib/guide.template.txt` | 安装说明，`{{APP}}` 替换为 app 名 |
| `lib/generate_background.swift` | 背景、卡片、箭头、提示文字的绘制代码 |
| `lib/settings.py` | 图标大小与位置、窗口大小 |

## 修改样式

- 改签名字号等：编辑 `config.env`，然后运行 `make-dmg --regenerate`（会覆盖 `lib/assets/`）。
- 改背景 / 箭头 / 卡片：编辑 `lib/generate_background.swift`，同样运行 `make-dmg --regenerate`。
- 改图标位置：编辑 `lib/settings.py`，直接打包即可，不需要重绘背景。

## 在项目打包脚本里调用

```bash
xcodebuild ... build
make-dmg "$BUILT_APP" -v "$VERSION" -o dist
```
