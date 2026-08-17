#!/bin/bash
# 安装 personal-knowledge-base 到 Claude Code skills 目录
# 用法：在 repo 任意位置运行 ./install.sh
set -e

SKILL_DIR="${HOME}/.claude/skills/personal-knowledge-base"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

# repo 本身就在 skills 目录时，已就位，无需复制
if [ "$SRC_DIR" = "$SKILL_DIR" ]; then
  echo "✅ personal-knowledge-base 已就位（${SKILL_DIR}），无需安装"
  exit 0
fi

echo "安装 personal-knowledge-base → ${SKILL_DIR}"
mkdir -p "${SKILL_DIR}"

# 只装 skill + 知识，不装数据/脚本/git
cp -f "${SRC_DIR}/SKILL.md" "${SKILL_DIR}/"
cp -f "${SRC_DIR}/CLAUDE.md" "${SKILL_DIR}/"
cp -R "${SRC_DIR}/references" "${SKILL_DIR}/"

echo "✅ 完成。Claude Code 里可用触发词：解读这篇 / 入库 / 解读并入库"
