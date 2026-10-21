#!/bin/bash
# Obsidian Web Clipper 本地调试构建脚本（Chrome 开发版）
# 用途：产出带 DEBUG_MODE=true 的 dist/ 目录，用于 chrome://extensions「加载已解压的扩展程序」
# 日志：logs/dev-build.log
# 用法：bash scripts/dev-build.sh

set -euo pipefail

# 定位项目根目录（脚本可能在任意工作目录下被调用）
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_DIR"

# 统一日志输出目录
mkdir -p logs
LOG_FILE="logs/dev-build.log"
: > "$LOG_FILE"

# 依赖缺失时自动安装
if [ ! -d node_modules ]; then
	echo "[dev-build] node_modules 不存在，先安装依赖..."
	npm install 2>&1 | tee -a "$LOG_FILE"
fi

echo "[dev-build] 开始 Chrome 开发构建（mode=development，DEBUG_MODE=true）..."
npx webpack --env BROWSER=chrome --mode development 2>&1 | tee -a "$LOG_FILE"

echo "[dev-build] 构建完成，产物目录：$PROJECT_DIR/dev（上游约定：development 构建输出到 dev/，production 才是 dist/）"
echo "[dev-build] 加载方式：chrome://extensions → 开发者模式 → 加载已解压的扩展程序 → 选择 dev 目录"
