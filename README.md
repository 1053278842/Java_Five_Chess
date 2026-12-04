# Java_Five_Chess

**15 × 15 棋盘上轮流落子，先连成五子的人赢。**

2018 年学 Java 时写的五子棋，双人本地对战：黑先白后、鼠标落子、五连判胜。2026 年补了构建脚本、窗口裁切修复和 exe 打包。

![Java](https://img.shields.io/badge/Java-8%2B-orange)
![Swing](https://img.shields.io/badge/UI-Swing-blue)
![Dependencies](https://img.shields.io/badge/dependencies-0-brightgreen)
![Package](https://img.shields.io/badge/package-exe-success)

![黑棋五连获胜](images/hero.png)

![落子过程](images/demo.gif)

## 这是什么

- 经典 15 × 15 五子棋，横竖斜任意方向连成 5 子即胜。
- 棋盘标了 A–O 列、1–15 行，右侧木纹栏显示当前该谁走，结束后显示「黑棋胜利 / 白棋胜利」。
- 纯本地双人，没有 AI；鼠标悬停会显示黄色落点提示。

## 能干什么

- **两个人下一盘**：黑先白后自动轮换，点已占的格子不会重复落子。
- **看清坐标**：棋盘带 A–O / 1–15 标注，方便复盘时说「H8」。
- **确认胜负**：每落一子从四个方向数连子，五连立即锁定棋局。
- **不想装 Eclipse**：JDK 8+ 加一条 `scripts/run.ps1` 就能跑。
- **只想玩**：Release 里的 exe 双击安装，自带 JRE。

## Quick Start

```powershell
git clone https://github.com/1053278842/Java_Five_Chess.git
cd Java_Five_Chess
powershell -ExecutionPolicy Bypass -File scripts/run.ps1
```

需要 JDK 8+（打包 exe 需要 JDK 17+）。或者直接下载 [Release](https://github.com/1053278842/Java_Five_Chess/releases) 里的 `FiveChess-1.0.0.exe`。

## 用起来是什么样

| 步骤 | 你会看到 |
| --- | --- |
| 启动 | 805 × 555 窗口，左侧棋盘、右侧木纹信息栏 |
| 移动鼠标 | 最近交叉点出现黄色圆点 |
| 左键点击 | 黑子/白子落下，轮次文字在「黑行 / 白行」间切换 |
| 五连 | 右侧显示红字「黑棋胜利」或「白棋胜利」，棋盘锁定 |

## 怎么实现的

```mermaid
flowchart LR
    A["鼠标点击"] --> B["吸附到最近交叉点"]
    B --> C{"该点已有子?"}
    C -- 是 --> A
    C -- 否 --> D["落子并记录 1/2"]
    D --> E["四方向数连子"]
    E --> F{">= 5 ?"}
    F -- 是 --> G["显示胜负并锁定"]
    F -- 否 --> A
```

- 棋盘状态是一个 15 × 15 的 `int[][]`：0 空、1 黑、2 白；落子用 `margin + index * 35` 换算成像素。
- 判胜从最后一手出发，向横、竖、两条斜线四个方向各数一遍，累计到 5 就结束。
- 绘制全部在 `ChessPanle.paint()` 里完成：背景图、网格线、坐标、棋子、悬停黄点。

## 打包成 exe

| 方式 | 命令 | 产物 |
| --- | --- | --- |
| 源码运行 | `scripts\run.ps1` | 直接开窗口 |
| 免安装 | `scripts\package-exe.ps1 -Portable` | `dist\FiveChess-1.0.0-portable.zip` |
| 安装包 | `scripts\package-exe.ps1` | `dist\FiveChess-1.0.0.exe`（自带 JRE） |

## 文档

| 文档 | 内容 |
| --- | --- |
| [docs/getting-started.md](docs/getting-started.md) | 环境、编译、运行、打包、目录结构 |
| [docs/architecture.md](docs/architecture.md) | 棋盘坐标、落子与判胜算法 |
| [docs/usage.md](docs/usage.md) | 操作步骤与规则 |
| [docs/troubleshooting.md](docs/troubleshooting.md) | 常见报错与排查 |
| [docs/changes.md](docs/changes.md) | 2026 年相对 2018 原版的改动 |

## 说明

- 原项目写于 2018 年，Eclipse 工程；2026 年修了窗口把棋盘最后一行裁掉的问题，并把判胜逻辑改成四方向计数。
- 没有 AI、没有悔棋、没有网络对战，就是一张棋盘两个人轮着下。
- 棋盘尺寸、格子间距都在 `ChessPanle` 顶部的常量里。

<details>
<summary>English</summary>

A local two-player Gomoku (five-in-a-row) game on a 15×15 board, built with Java Swing. Click to place black/white stones, hover to preview the intersection, and the game detects five in a row horizontally, vertically, or diagonally and locks the board with a winner banner.

</details>