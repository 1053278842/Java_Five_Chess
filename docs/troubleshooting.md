# 常见问题

## 窗口底部少一行 / 棋盘被裁

2026 年已修。原版 `GameFrame` 用 `setSize(w, h)`（外框尺寸），客户区比棋盘小约 64px，第 15 行会被裁掉。现在改为 `add(panel)` + `pack()`，并按 `ChessPanle.getPreferredSize()`（805 × 555）计算窗口。

## 启动 NPE / 背景全黑

图片没进 classpath。确认 `build/classes/img/` 里有 `BackGround2.jpg`、`Tool_bg.jpg`、`Chess_b.png`、`Chess_w.png`：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build.ps1
```

## 点了没反应 / 落子位置偏一格

- 点击必须落在棋盘范围内（`margin ~ margin + 14 * grid_span`）；
- 落点会四舍五入到最近交叉点，点在两个交叉点正中间时取右边/下边；
- 如果窗口被系统缩放（125% / 150%），Java 会自动做 DPI 缩放，坐标仍然按逻辑像素计算，不需要手动换算。

## 五连了但没提示

确认是**同一条线**上的 5 子，且中间没有对方棋子。判胜只看最后一手所在的横、竖、两条斜线；如果五个子不在一条线上（比如拐弯），不算赢。

## 黑棋/白棋图片不显示

`Tool.getImage()` 返回 `null` 时 `paint()` 会静默画不出棋子。检查：

```powershell
Get-ChildItem build\classes\img
```

路径是 `/img/Chess_b.png`（小写 `img`），Windows 上大小写不敏感，Linux/jar 里敏感。

## 中文乱码

源码是 UTF-8，编译脚本带 `-encoding UTF-8`。控制台乱码用 `chcp 65001`。

## `jpackage` 报 WiX 相关错误

打包脚本与另外两个项目一致：

- 缺 WiX → 脚本自动下载到 `.tools/wix`，或 `-Portable` 跳过；
- `ICE39` → `--vendor` 不能是纯数字，脚本里固定用 `NINGMEI`。

## 双击 exe 没反应

per-user 安装到 `%LOCALAPPDATA%\FiveChess`；被杀毒拦了加白名单，或改用免安装 zip。