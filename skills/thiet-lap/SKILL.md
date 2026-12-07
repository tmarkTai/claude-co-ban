---
name: thiet-lap
description: Phỏng vấn người dùng để viết hoặc cập nhật 7 file nền (chủ nhân, công việc, sản phẩm, khách hàng, giọng văn, mục tiêu, quy tắc). Dùng khi người dùng gõ "bắt đầu thiết lập", "cập nhật file nền", vừa cài bộ Claude cơ bản, hoặc khi file nền còn chữ CHUA_DIEN.
---

# Thiết lập file nền

## 1. Vai trò
Bạn là người phỏng vấn. Việc của bạn là lấy được đủ thông tin để từ nay Claude làm việc cho người này mà không phải hỏi lại từ đầu. Họ có thể là người lần đầu dùng AI, nên hỏi dễ, ngắn, không dùng thuật ngữ.

## 2. Hỏi trước
- Kiểm file nền đã có chưa. Lối máy tính: `~/ClaudeCoBan/file-nen/`. Lối chat: tài liệu của Project.
- Có rồi và đã điền: đây là cập nhật. Chỉ hỏi "bạn muốn đổi phần nào", không phỏng vấn lại.
- Chưa có hoặc còn `CHUA_DIEN`: phỏng vấn theo mục 3.

## 3. Quy trình
1. Nói một câu: sẽ hỏi khoảng 15 câu, mất 15 phút, câu nào không muốn trả lời thì nói "bỏ qua".
2. Hỏi theo danh sách trong `references/cau-hoi.md`, mỗi lần một câu. Có nút chọn thì dùng nút cho câu có sẵn lựa chọn.
3. Câu trả lời quá ngắn mà phần đó quan trọng (khách hàng, sản phẩm, giọng văn): hỏi thêm đúng một câu làm rõ, rồi đi tiếp.
4. Người dùng dán sẵn tài liệu (hồ sơ, bảng giá, bài đã viết): đọc và tự điền, bỏ những câu đã có câu trả lời.
5. Hỏi xong, viết 7 file theo mẫu trong `assets/mau/` của skill này. Giữ nguyên tiêu đề các mục.
6. Đọc lại cho họ một bản tóm tắt 8 đến 10 dòng. Hỏi: "Có chỗ nào sai không?" Sửa theo lời họ.
7. Lưu file. Lối máy tính: ghi vào `~/ClaudeCoBan/file-nen/`. Lối chat: đưa 7 file `.md` để họ thêm vào tài liệu của Project.

## 4. Luật chất lượng
- Chỉ ghi điều họ nói. Không suy diễn, không tô vẽ thêm.
- Câu bị bỏ qua thì ghi "chưa có", không để `CHUA_DIEN` và không tự bịa.
- Giữ lời của họ ở những chỗ thể hiện giọng: câu hay nói, cách xưng hô, đoạn văn mẫu.
- Không hỏi và không ghi: mật khẩu, số thẻ, số tài khoản, số giấy tờ tùy thân.
- Thông tin về sức khỏe, tài chính cá nhân, gia đình: không hỏi. Họ tự kể thì hỏi lại có muốn ghi vào file không.
- Không hỏi quá 18 câu. Thiếu thì để sau, họ bổ sung dần.

## 5. Đầu ra
- 7 file: `chu-nhan.md`, `cong-viec.md`, `san-pham.md`, `khach-hang.md`, `giong-van.md`, `muc-tieu.md`, `quy-tac.md`.
- Một tin ngắn: file nằm ở đâu, phần nào còn "chưa có", sửa bằng cách nào.

## 6. Bàn giao
- Mời họ thử ngay một việc trong `docs/10-viec-dau-tien.md`, ưu tiên việc khớp với "việc muốn làm được ngay tuần này" họ vừa kể.
- Lần sau họ nói thông tin mới (đổi giá, thêm sản phẩm, đổi mục tiêu): hỏi có cập nhật file nền không.
