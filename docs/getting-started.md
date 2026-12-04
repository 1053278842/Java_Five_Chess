# 快速开始

## 环境要求

| 用途 | 要求 |
| --- | --- |
| 源码运行 | JDK 8 或更高 |
| 打包 exe | JDK 17 或更高（`jpackage`） |
| 打包 exe（Windows） | WiX Toolset 3.14（脚本会自动下载） |

没有第三方依赖，不需要 Maven / Gradle。

## 获取代码

```powershell
git clone https://github.com/1053278842/Java_Five_Chess.git
cd Java_Five_Chess
```

## 源码运行（Windows）

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build.ps1
powershell -ExecutionPolicy Bypass -File scripts/run.ps1
```

## 源码运行（Linux / macOS）

```bash
bash scripts/build.sh
bash scripts/run.sh
```

## 手动编译

```powershell
New-Item -ItemType Directory -Force build\classes | Out-Null
javac -encoding UTF-8 -d build\classes (Get-ChildItem src -Recurse -Filter *.java).FullName
Copy-Item src\img build\classes\img -Recurse
java -cp build\classes UI.GameFrame
```

图片必须放在 classpath 根目录的 `img/` 下，代码里用 `/img/xxx.jpg` 读取；漏拷会 NPE。

## 打包成 exe

```powershell
# 安装包（每用户安装）
powershell -ExecutionPolicy Bypass -File scripts/package-exe.ps1

# 免安装目录 + zip
powershell -ExecutionPolicy Bypass -File scripts/package-exe.ps1 -Portable
```

产物在 `dist/`：`FiveChess-1.0.0.exe` 或 `FiveChess-1.0.0-portable.zip`。

## 目录结构

```
Java_Five_Chess/
├── src/UI/
│   ├── GameFrame.java    # 窗口入口
│   ├── ChessPanle.java   # 棋盘、落子、判胜、绘制
│   ├── Chesses.java      # 一颗棋子的图片与坐标
│   └── Tool.java         # 图片加载
├── src/img/              # 棋盘、木纹、黑白子素材
├── scripts/
├── images/
├── docs/
└── README.md
```

## 用 Eclipse 打开

`File → Import → Existing Projects into Workspace`，选仓库根目录，运行 `src/UI/GameFrame.java`。Eclipse 会把 `src/img` 复制到 `bin/img`。

> 注意包名是 `UI`，类名是 `ChessPanle`（原作者的拼写，保持不改，避免破坏原有引用）。