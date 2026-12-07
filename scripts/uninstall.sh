#!/usr/bin/env bash
# Gỡ bộ "Claude cơ bản". Giữ lại thư mục file nền vì đó là dữ liệu của bạn.
set -euo pipefail

SKILLS_DIR="${CLAUDE_HOME:-$HOME/.claude}/skills"
CLAUDE_MD="${CLAUDE_HOME:-$HOME/.claude}/CLAUDE.md"
DATA_DIR="${CLAUDE_CO_BAN_HOME:-$HOME/ClaudeCoBan}/file-nen"
BEGIN="<!-- claude-co-ban:bat-dau -->"
END="<!-- claude-co-ban:ket-thuc -->"

if [ -d "$SKILLS_DIR" ]; then
  for d in "$SKILLS_DIR"/*/; do
    [ -e "$d.claude-co-ban" ] || continue
    rm -rf "$d"
    echo "đã gỡ skill $(basename "$d")"
  done
fi

if [ -f "$CLAUDE_MD" ] && grep -qF "$BEGIN" "$CLAUDE_MD"; then
  tmp="$(mktemp)"
  awk -v b="$BEGIN" -v e="$END" '
    index($0, b) { skip = 1 }
    !skip { print }
    index($0, e) { skip = 0 }
  ' "$CLAUDE_MD" > "$tmp"
  cat "$tmp" > "$CLAUDE_MD"
  rm -f "$tmp"
  echo "đã gỡ ghi chú trong $CLAUDE_MD"
fi

echo "XONG. File nền của bạn vẫn còn ở $DATA_DIR. Muốn xóa hẳn thì bạn tự xóa thư mục đó."
