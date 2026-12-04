# 相对原版的改动

原项目是 2018 年的 Eclipse 工程，只提交了 `src`、`bin` 和 Eclipse 配置。2026 年为了能直接跑、能打包、能对外介绍做了以下改动，棋规和界面风格保持不变。

## 修复

| 问题 | 现象 | 处理 |
| --- | --- | --- |
| 窗口按外框设大小 | `setSize(785, 585)` 让客户区只有约 761 × 521，棋盘第 15 行和右侧信息栏被裁 | 按 `ChessPanle.getPreferredSize()`（805 × 555）+ `pack()` 定窗口 |
| 棋盘面板尺寸算错 | 面板 `w = 16 * 35 + 60 = 620`、`h = 820`，与实际绘制区域（555 × 555 + 250 信息栏）不符 | 改成 `margin + grid_span * row + toolWidth` × `margin + grid_span * cow` |
| 判胜靠整段扫描 | 计数器 `bcount` 在横/竖/斜之间不清零，可能误判；斜线分支只覆盖特定对角线 | 改成从最后一手向四个方向双向计数 |
| 赢了只打印控制台 | 界面没有任何提示，玩家不知道已经赢了 | 右侧显示红字「黑棋胜利 / 白棋胜利」，并锁定棋盘 |
| 结束后还能继续落子 | 胜负已分但轮次和落子继续 | `result` 非空时 `mouseClicked` 直接返回 |
| 源码是 GBK | GitHub 显示乱码，非 Windows 编译失败 | 全部转 UTF-8，编译统一 `-encoding UTF-8` |

## 新增

| 文件 | 用途 |
| --- | --- |
| `scripts/build.ps1` / `build.sh` | 编译并把 `src/img` 拷进 classpath |
| `scripts/run.ps1` / `run.sh` | 编译并启动 |
| `scripts/package-exe.ps1` | `jpackage` 打 exe / 免安装 zip |
| `.gitignore` / `.gitattributes` | 忽略构建产物，统一换行符 |
| `images/` | 截图、动画、应用图标 |
| `docs/` | 本套文档 |

## 删除

- `bin/**/*.class`：Eclipse 编译产物，已过时。
- `GameFrame` 里没用的 `btn_span / w / h` 字段。

## 没有改的部分

- 棋盘素材、木纹、字体、配色保持原样。
- 类名 `ChessPanle`、包名 `UI` 保持原样（原作者的拼写），避免破坏已有引用。
- 仍然是纯本地双人对战，没有加 AI / 悔棋 / 存档。