#!/usr/bin/env bash
# 在 Linux / macOS 上运行（Windows 请用 scripts/run.ps1）
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d build/classes ]; then
  bash scripts/build.sh
fi

JAVA="${JAVA:-java}"
exec "$JAVA" -cp build/classes UI.GameFrame
