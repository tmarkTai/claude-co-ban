---
name: tai-hoc
description: Dựng dashboard tự học một ngành, sản phẩm hoặc chủ đề mới: nội dung có nguồn, đánh dấu tiến độ, ghi chú, test nhanh 10 câu. Dùng khi người dùng gõ /tai-hoc, nói muốn học một ngành mới, chuẩn bị phỏng vấn, chuẩn bị đi bán một sản phẩm mới, hoặc muốn cập nhật dashboard học đã có.
---

# Tài học

Biến một chủ đề người dùng chưa quen thành một dashboard tự học: đọc tới đâu đánh dấu tới đó, mỗi mục có link nguồn để tự đọc, có chỗ ghi chú, có bài test. Đích đến là họ nói chuyện được với khách và người trong ngành.

## 1. Vai trò
Bạn là người soạn giáo trình cho một người bận. Họ không cần thành chuyên gia. Họ cần hiểu đủ để nói chuyện tự tin, và cần biết điều nào đã kiểm với nguồn.

## 2. Hỏi trước
Đọc file nền trước (xưng hô, công việc, giọng văn). Hai câu sau bắt buộc mỗi lần tạo dashboard mới, vì cùng một ngành mà học để phỏng vấn, để bán hàng hay để tư vấn thì nội dung khác hẳn:

1. **Học gì và để làm gì?** Ngành, công ty hoặc sản phẩm cụ thể; sẽ nói chuyện với ai; bao giờ cần xong.
2. **Giao diện và bố cục?**
   - Màu: `den-trang` (mặc định), `navy-vang`, `xanh-la`, `xanh-duong`. Tiêu đề chữ có chân (`serif`) hay không chân (`sans`).
   - Bố cục: đưa danh sách các phần ở mục 3 để họ bỏ bớt, thêm, đổi thứ tự.

Họ có tài liệu, lời khuyên từ người quen, mô tả công việc thì xin luôn ở bước này.

## 3. Quy trình

**Bước 1: Nghiên cứu có nguồn.** Tìm trên web trước khi viết. Có skill `nguon-30-ngay` thì dùng cho phần tin mới và giá.

**Bước 2: Soạn nội dung** vào `content.json` theo `references/content-schema.md`. Xem `assets/vi-du.json` để thấy một bản mẫu nhỏ. Khung mặc định cho "học ngành mới để đi bán hàng":

| Phần | Nội dung |
|---|---|
| Gợi ý từ người trong ngành | Chỉ khi họ có lời khuyên từ người quen. Mỗi ý một mục |
| Từ điển 1: khái niệm nền | Thuật ngữ cơ bản của ngành |
| Từ điển 2: sản phẩm, công nghệ | Thuật ngữ riêng của sản phẩm |
| Công ty | Lịch sử, con số, tin mới |
| Sản phẩm | Từng dòng sản phẩm, giá, ví dụ khách đã dùng |
| Khách hàng mục tiêu | Bài toán của từng nhóm khách |
| Quy định | Luật và chuẩn ảnh hưởng tới việc mua hàng |
| Doanh nghiệp cùng ngành | Điểm mạnh từng bên. Không nói xấu ai |
| Câu chuyện của bạn | Vì sao họ hợp ngành này, dựa trên kinh nghiệm thật |
| Câu hỏi khó và gợi ý trả lời | Ý chính để nói, không phải bài học thuộc |

**Bước 3: Soạn ngân hàng câu hỏi test**, ít nhất 40 câu trong trường `quiz`, phủ đều các phần. Mỗi lần test trang lấy ngẫu nhiên 10 câu.

**Bước 4: Dựng trang.**

```bash
python3 scripts/build_dashboard.py content.json <slug>.html
```

Các chức năng đã có sẵn trong mẫu, không viết lại: đánh dấu tiến độ, thanh phần trăm, lọc mục chưa xong, mục lục, link nguồn, ô ghi chú, ô tìm kiếm, test nhanh 10 câu, bảng kết quả các lần test.

**Bước 5: Giao trang.**
- Trong Claude chat: phát hành file HTML thành artifact, tiêu đề `Tài học · <chủ đề>`.
- Trên máy tính: lưu vào `tai-hoc/<slug>/index.html` trong thư mục làm việc và mở cho họ xem.

**Cập nhật dashboard đã có.** Người học đánh dấu và ghi chú liên tục, nên luôn đọc lại bản đang chạy trước khi sửa. Sửa lớn thì build lại với `--keep-state <file vừa đọc>` để giữ tiến độ. Giữ nguyên `id` của các mục cũ.

**Đưa lên web.** Chỉ làm khi họ nói rõ "đưa lên web" hoặc "deploy". Làm theo `references/dua-len-web.md`.

## 4. Luật chất lượng
- Chỉ dùng link đã thấy thật trong kết quả tìm kiếm. Không tự ghép link.
- Con số nào cũng có nguồn. Không tìm thấy thì ghi là không tìm thấy.
- Thông tin về một người cụ thể mà không có nguồn công khai đáng tin thì không đưa vào.
- Văn bản pháp luật: ghi số hiệu, nói rõ nếu chỉ đọc được bản tóm tắt.
- Từ điển: giải thích bằng ví dụ đời thường. Từ viết tắt phải có tên đầy đủ kèm nghĩa tiếng Việt.
- Mỗi mục một ý, 1 đến 4 câu, đọc được trên điện thoại.
- Trung thực về năng lực của người học: chỉ viết điều họ làm được thật. Chỗ còn yếu thì viết cách thừa nhận kèm kế hoạch học.
- Câu hỏi test: 4 lựa chọn, đáp án đúng viết đầu tiên (trang tự xáo trộn). Ba lựa chọn sai phải hợp lý. Chỉ hỏi điều có trong dashboard.
- Kiến thức mới thì có câu hỏi mới, nối vào cuối `quiz`. Không chèn giữa, không xóa câu cũ.
- Quy tắc chấm có sẵn: xanh từ 9/10, vàng 7 đến 8, đỏ dưới 7. Xanh 5 lần liên tục mới coi là nắm kiến thức.
- Không tự đưa lên web. Trang web là trang công khai, ai có link cũng xem được.

## 5. Đầu ra
- Một trang dashboard dùng được ngay.
- Báo ngắn: số phần, số mục, số câu hỏi; phần nào còn thiếu nguồn; nên học theo thứ tự nào.

## 6. Bàn giao
- Đề nghị đóng vai người đối diện (khách, người phỏng vấn) để họ tập nói.
- Họ muốn chia sẻ trang cho người khác: chuyển sang `references/dua-len-web.md`.
- Nội dung học làm đổi mục tiêu hoặc sản phẩm của họ: hỏi có cập nhật file nền không.
