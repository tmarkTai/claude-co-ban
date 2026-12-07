# Bộ cài này ghi gì vào máy bạn

Chỉ áp dụng cho lối B (mục Code). Lối A không ghi gì vào máy.

## Script cài (`scripts/install.sh`) ghi vào ba nơi

| Nơi | Ghi gì | Vì sao |
|---|---|---|
| `~/ClaudeCoBan/file-nen/` | 7 file mẫu trống | Nơi chứa thông tin của bạn sau khi phỏng vấn |
| `~/.claude/skills/` | 7 thư mục skill của bộ này | Để Claude dùng được skill ở mọi phiên |
| `~/.claude/CLAUDE.md` | Một khối 6 dòng, nằm giữa hai dòng đánh dấu `claude-co-ban` | Để phiên Claude mới biết đọc file nền ở đâu |

Script không tải gì từ mạng, không cần mật khẩu máy, không tự chạy khi khởi động, không gửi dữ liệu đi đâu.

Skill đã có sẵn cùng tên trên máy bạn: script bỏ qua, không ghi đè.

## Một skill có tải thêm từ mạng khi bạn dùng

Skill `lam-web` lần đầu dùng sẽ tải thư viện mẫu thiết kế từ repo gốc của MotionSites trên GitHub (khoảng 20 file chữ và ảnh). Nó chỉ tải khi bạn nhờ làm web.

## Skill tùy chọn

`scripts/cai-tuy-chon.sh tai-hoc` chép thêm một thư mục skill vào `~/.claude/skills/`. Nó chỉ chạy khi bạn gõ "cài tai-hoc". Skill này không tự đưa gì lên mạng; việc đưa trang học lên Netlify chỉ diễn ra khi bạn yêu cầu và dùng tài khoản của chính bạn.

## Gỡ

```text
bash ~/ClaudeCoBan/repo/scripts/uninstall.sh
```

Lệnh này gỡ 7 skill và khối trong `CLAUDE.md`. Nó giữ lại `~/ClaudeCoBan/file-nen/` vì đó là dữ liệu của bạn. Muốn xóa hẳn thì bạn tự xóa thư mục đó.

## Điều bộ này không làm

- Không đọc mật khẩu, khóa SSH, cookie trình duyệt.
- Không gửi email, đăng bài, xóa file khi bạn chưa cho phép từng lần.
- Không thu thập thông tin của bạn về cho người soạn bộ cài.
