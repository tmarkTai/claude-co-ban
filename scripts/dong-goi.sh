#!/usr/bin/env bash
# Đóng gói mỗi skill thành một file .skill trong dist/ để tải lên Claude chat (lối A).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$REPO/dist"
rm -f "$REPO"/dist/*.skill

cd "$REPO/skills"
for d in */; do
  name="${d%/}"
  [ -f "$name/SKILL.md" ] || { echo "thiếu SKILL.md trong $name" >&2; exit 1; }
  zip -qr -X "$REPO/dist/$name.skill" "$name" -x "*/.DS_Store" "*/.claude-co-ban"
  echo "đã đóng gói dist/$name.skill"
done

# Skill tùy chọn: đóng gói riêng vào dist/tuy-chon/
mkdir -p "$REPO/dist/tuy-chon"
rm -f "$REPO"/dist/tuy-chon/*.skill
cd "$REPO/tuy-chon"
for d in */; do
  name="${d%/}"
  [ -f "$name/SKILL.md" ] || { echo "thiếu SKILL.md trong tuy-chon/$name" >&2; exit 1; }
  zip -qr -X "$REPO/dist/tuy-chon/$name.skill" "$name" -x "*/.DS_Store" "*/.claude-co-ban" "*/__pycache__/*"
  echo "đã đóng gói dist/tuy-chon/$name.skill"
done
