#!/usr/bin/env bash
# 在 Linux / macOS 上编译（Windows 请用 scripts/build.ps1）
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

mkdir -p build/classes
JAVAC="${JAVAC:-javac}"
find src -name '*.java' -print0 | xargs -0 "$JAVAC" -encoding UTF-8 -d build/classes

# 把图片资源放到 classpath 根目录，代码里用 /Img 或 /img 读取
if [ -d src/Img ]; then cp -R src/Img build/classes/Img; fi
if [ -d src/img ]; then cp -R src/img build/classes/img; fi

echo "编译完成：build/classes"
