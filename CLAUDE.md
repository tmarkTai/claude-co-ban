# Gửi Claude làm việc trong thư mục này

Đây là bộ cài "Claude cơ bản" cho người mới.

- Chưa có `~/ClaudeCoBan/file-nen/`, hoặc file trong đó còn chữ `CHUA_DIEN`: máy này chưa cài xong. Đọc [BAT-DAU.md](BAT-DAU.md) và làm theo từ đầu.
- Đã cài xong: đọc các file trong `~/ClaudeCoBan/file-nen/` trước khi làm việc cho chủ máy.
- Thông tin riêng của một người (tên, công ty, khách hàng, giá) không bao giờ ghi vào thư mục repo này. Chạy `bash scripts/kiem-rieng-tu.sh` trước khi báo xong mọi thay đổi.
- Sửa skill: giữ khung 6 phần (vai trò, hỏi trước, quy trình, luật chất lượng, đầu ra, bàn giao), rồi chạy `bash scripts/dong-goi.sh` để đóng gói lại thư mục `dist/`.
