#!/usr/bin/env bash
# Cài một skill tùy chọn (lối B). Ví dụ: bash scripts/cai-tuy-chon.sh tai-hoc
# Không tải gì từ mạng. Gỡ bằng scripts/uninstall.sh như các skill khác.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${CLAUDE_HOME:-$HOME/.claude}/skills"
name="${1:-}"

if [ -z "$name" ] || [ ! -f "$REPO/tuy-chon/$name/SKILL.md" ]; then
  echo "Skill tùy chọn hiện có:"
  for d in "$REPO"/tuy-chon/*/; do echo "  $(basename "$d")"; done
  echo "Cách dùng: bash scripts/cai-tuy-chon.sh <tên>"
  exit 1
fi

if [ -e "$SKILLS_DIR/$name" ] && [ ! -e "$SKILLS_DIR/$name/.claude-co-ban" ]; then
  echo "Bỏ qua: máy đã có skill tên $name, không ghi đè."
  exit 0
fi

mkdir -p "$SKILLS_DIR"
rm -rf "$SKILLS_DIR/$name"
cp -R "$REPO/tuy-chon/$name" "$SKILLS_DIR/$name"
: > "$SKILLS_DIR/$name/.claude-co-ban"
echo "XONG: đã cài $name. Mở phiên Claude mới để dùng."
