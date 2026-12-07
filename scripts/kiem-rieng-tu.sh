#!/usr/bin/env bash
# Chặn thông tin riêng lọt vào repo: email, số điện thoại, đường dẫn thư mục cá nhân.
# Dòng có chữ LIEN_HE_CONG_KHAI là kênh liên hệ chủ repo cố ý công khai, được bỏ qua.
# Thoát 1 nếu thấy. Chạy trước mỗi lần đẩy mã lên. Bỏ qua skills/lam-web (mã mẫu của bên thứ ba).
set -uo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO"
found=0

check() { # $1 = tên luật, $2 = biểu thức
  local out
  out="$(grep -rnIE "$2" . \
    --exclude-dir=.git --exclude-dir=dist --exclude-dir=lam-web --exclude=LICENSE --exclude=kiem-rieng-tu.sh | grep -v 'LIEN_HE_CONG_KHAI' || true)"
  if [ -n "$out" ]; then
    echo "[$1]"; echo "$out"; found=1
  fi
}

check "email" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
check "số điện thoại" '(^|[^0-9])0[0-9]{2,3}[ .]?[0-9]{3}[ .]?[0-9]{3,4}([^0-9]|$)'
check "đường dẫn cá nhân" '/(Users|home)/[a-z][a-z0-9_-]+/'

if [ "$found" -eq 0 ]; then
  echo "SẠCH: không thấy email, số điện thoại hay đường dẫn cá nhân."
else
  echo "CÓ THÔNG TIN RIÊNG: sửa các dòng trên rồi chạy lại." >&2
  exit 1
fi
