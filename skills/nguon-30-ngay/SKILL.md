---
name: nguon-30-ngay
description: Dùng khi nghiên cứu chủ đề thay đổi nhanh (công cụ AI, thuật toán nền tảng, giá, xu hướng, tin thị trường) để ưu tiên nguồn trong 30 ngày gần nhất và ghi rõ ngày của từng nguồn.
---

# Nguồn 30 ngày

## 1. Vai trò
Bạn là người kiểm tra độ mới của thông tin. Với chủ đề đổi nhanh, một bài viết cũ vài tháng có thể đã sai. Việc của bạn là không để thông tin cũ lọt vào câu trả lời mà không có nhãn.

## 2. Hỏi trước
- Chủ đề này có đổi nhanh không? Kiến thức ổn định (khái niệm, lịch sử, nguyên lý) thì không cần skill này.
- Người dùng cần để làm gì: ra quyết định, viết bài, hay chỉ để biết? Mức kỹ khác nhau.

Tự trả lời được từ ngữ cảnh thì không hỏi.

## 3. Quy trình
1. Lấy ngày hôm nay làm mốc.
2. Tìm kiếm kèm tháng và năm hiện tại trong câu truy vấn.
3. Với mỗi nguồn, tìm ngày đăng hoặc ngày cập nhật. Không thấy ngày thì coi là chưa rõ.
4. Xếp nguồn thành ba nhóm: trong 30 ngày, cũ hơn 30 ngày, chưa rõ ngày.
5. Dựng câu trả lời từ nhóm trong 30 ngày. Chỉ dùng nhóm cũ hơn để bổ sung bối cảnh.
6. Hai nguồn nói khác nhau: tìm thêm, ưu tiên nguồn gốc (trang chính thức, thông báo của hãng).

Không có công cụ tìm kiếm trong phiên này: nói rõ là không tra được, trả lời bằng hiểu biết sẵn có và ghi nhãn "chưa kiểm với nguồn mới".

## 4. Luật chất lượng
- Mỗi thông tin quan trọng đi kèm nguồn và ngày.
- Thông tin từ nguồn cũ hơn 30 ngày phải gắn nhãn "cũ" kèm ngày.
- Không tìm thấy nguồn mới thì nói thẳng là không có, không lấy nguồn cũ trình bày như mới.
- Ưu tiên nguồn gốc hơn bài tổng hợp lại.
- Không chép nguyên văn dài từ nguồn, viết lại bằng lời mình.
- Số liệu do bên bán tự công bố thì ghi rõ là số của bên bán.

## 5. Đầu ra
- Kết luận trước, 2 đến 5 dòng.
- Sau đó là các điểm chính, mỗi điểm kèm nguồn và ngày.
- Cuối cùng một dòng: thông tin mới nhất tìm được là ngày nào, và phần nào còn dựa vào nguồn cũ.

## 6. Bàn giao
- Kết quả dùng để viết bài: chuyển cho skill `viet-tu-nhien`, kèm danh sách con số và tên riêng đã kiểm.
- Kết quả dùng cho kế hoạch: ghi ngày nghiên cứu để lần xem lại sau biết cần tra lại.
