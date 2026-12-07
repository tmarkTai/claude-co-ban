#!/usr/bin/env bash
# Cài bộ "Claude cơ bản" (lối B). Ghi vào đúng ba nơi, xem docs/an-toan.md.
# Không tải gì từ mạng, không cần mật khẩu máy.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${CLAUDE_HOME:-$HOME/.claude}/skills"
CLAUDE_MD="${CLAUDE_HOME:-$HOME/.claude}/CLAUDE.md"
DATA_DIR="${CLAUDE_CO_BAN_HOME:-$HOME/ClaudeCoBan}/file-nen"
BEGIN="<!-- claude-co-ban:bat-dau -->"
END="<!-- claude-co-ban:ket-thuc -->"

echo "1/3 Skill -> $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"
for d in "$REPO"/skills/*/; do
  name="$(basename "$d")"
  if [ -e "$SKILLS_DIR/$name" ] && [ ! -e "$SKILLS_DIR/$name/.claude-co-ban" ]; then
    echo "  bỏ qua $name (máy đã có skill cùng tên, không ghi đè)"
    continue
  fi
  rm -rf "$SKILLS_DIR/$name"
  cp -R "$d" "$SKILLS_DIR/$name"
  : > "$SKILLS_DIR/$name/.claude-co-ban"
  echo "  đã cài $name"
done

echo "2/3 File nền -> $DATA_DIR"
mkdir -p "$DATA_DIR"
for f in "$REPO"/skills/thiet-lap/assets/mau/*.md; do
  name="$(basename "$f")"
  if [ -e "$DATA_DIR/$name" ]; then
    echo "  giữ nguyên $name (đã có)"
  else
    cp "$f" "$DATA_DIR/$name"
    echo "  đã tạo $name"
  fi
done

echo "3/3 Ghi chú cho Claude -> $CLAUDE_MD"
mkdir -p "$(dirname "$CLAUDE_MD")"
touch "$CLAUDE_MD"
if grep -qF "$BEGIN" "$CLAUDE_MD"; then
  echo "  đã có sẵn, không ghi thêm"
else
  {
    echo ""
    echo "$BEGIN"
    echo "## File nền của chủ máy (bộ Claude cơ bản)"
    echo "- Trước khi làm việc cho chủ máy, đọc các file trong $DATA_DIR."
    echo "- File còn chữ CHUA_DIEN nghĩa là chưa thiết lập: dùng skill thiet-lap."
    echo "- Tuân theo quy-tac.md trong thư mục đó. Mâu thuẫn với yêu cầu trong chat thì hỏi lại."
    echo "- Chủ máy muốn học một ngành hoặc chủ đề mới mà chưa có skill tai-hoc: gợi ý một lần, họ gõ 'cài tai-hoc' thì chạy scripts/cai-tuy-chon.sh tai-hoc trong repo bộ cài."
    echo "$END"
  } >> "$CLAUDE_MD"
  echo "  đã ghi"
fi

echo "XONG. Bước tiếp theo: Claude phỏng vấn bạn bằng skill thiet-lap."
