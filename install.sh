#!/usr/bin/env bash
# 安装五个中文 humanizer skill
# 用法：
#   ./install.sh                      # 装到 ~/.agents/skills（DSH 默认）
#   ./install.sh ~/.claude/skills     # 装到 Claude Code
set -euo pipefail

TARGET="${1:-$HOME/.agents/skills}"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [ ! -d "$SRC" ]; then
  echo "找不到 skills 目录：$SRC" >&2
  exit 1
fi

mkdir -p "$TARGET"

count=0
for dir in "$SRC"/*/; do
  name="$(basename "$dir")"
  rm -rf "$TARGET/$name"
  cp -R "$dir" "$TARGET/$name"
  echo "  + $name"
  count=$((count + 1))
done

echo ""
echo "已安装 $count 个 skill 到 $TARGET"
echo ""
echo "提示：不要再同时挂通用 humanizer（只吃「去 AI 味」的那类），触发词会打架。"
