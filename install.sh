#!/usr/bin/env bash
#
# install.sh — Codex Auth Manager 一键安装脚本
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="${HOME}/bin"
PROFILES_DIR="${HOME}/.codex-auth-profiles"
BIN_FILE="${REPO_DIR}/bin/codex-auth"

echo "━━━ Codex Auth Manager 安装 ━━━"
echo ""

# 1. 检查依赖
if ! command -v python3 &>/dev/null; then
  echo "✗ 需要 Python 3，请先安装: https://www.python.org/downloads/"
  exit 1
fi

# 2. 创建 profiles 存储目录
mkdir -p "${PROFILES_DIR}"
echo "✓ 已创建 profiles 目录: ${PROFILES_DIR}"

# 3. 安装 CLI 工具
mkdir -p "${BIN_DIR}"
if [[ -f "${BIN_FILE}" ]]; then
  cp "${BIN_FILE}" "${BIN_DIR}/codex-auth"
  chmod +x "${BIN_DIR}/codex-auth"
  echo "✓ 已安装 CLI: ${BIN_DIR}/codex-auth"
else
  echo "✗ 未找到 ${BIN_FILE}"
  exit 1
fi

# 4. 检查 PATH
if [[ ":$PATH:" != *":${BIN_DIR}:"* ]]; then
  echo ""
  echo "⚠ ${BIN_DIR} 不在 PATH 中。添加以下到你的 ~/.zshrc 或 ~/.bashrc:"
  echo ""
  echo '    export PATH="${HOME}/bin:${PATH}"'
  echo ""
  echo "然后运行: source ~/.zshrc"
else
  echo "✓ ${BIN_DIR} 已在 PATH 中"
fi

# 5. 检查 codex-auth-helper 扩展
echo ""
echo "━━━ 前置要求 ━━━"
echo ""
echo "需要先安装 codex-auth-helper Chrome 扩展来导出 auth.json:"
echo "  https://github.com/zhishile/codex-auth-helper"
echo ""

# 6. 完成
echo "━━━ 安装完成 ━━━"
echo ""
echo "快速开始:"
echo "  codex-auth import ~/Downloads/auth.json <profile名>  导入账号"
echo "  codex-auth auto                                     自动检测导入"
echo "  codex-auth list                                     列出账号"
echo "  codex-auth switch <profile名>                        切换账号"
echo "  codex-auth help                                     查看帮助"
echo ""
