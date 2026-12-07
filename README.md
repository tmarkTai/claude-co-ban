# Claude cơ bản

Bộ cài cho người mới dùng Claude. Cài xong, Claude hỏi bạn vài câu, tự ghi lại bạn là ai, làm gì, bán gì, viết giọng nào. Từ đó mỗi lần bạn nhờ việc, Claude đã biết bối cảnh và không phải hỏi lại từ đầu.

Do Tmark Tài soạn cho lớp Claude cơ bản. Ai cũng dùng được, không cần biết lập trình.

## Bạn nhận được gì

| Phần | Nó làm gì cho bạn |
|---|---|
| Bộ câu hỏi thiết lập | Claude phỏng vấn bạn khoảng 15 phút rồi tự viết 7 file nền |
| 7 file nền | Chủ nhân, công việc, sản phẩm, khách hàng, giọng văn, mục tiêu, quy tắc |
| 7 skill | Thiết lập, hỏi trước khi làm, viết tự nhiên, nguồn 30 ngày, quét skill lạ, recap họp, làm web |
| 10 việc đầu tiên | Danh sách việc thử ngay để quen tay |

## Chọn lối cài

Bạn dùng gói Claude nào thì đi lối đó. Giá gói xem tại https://claude.com/pricing.

| Bạn đang có | Lối cài | Mất bao lâu |
|---|---|---|
| Gói Pro (khoảng 20 USD/tháng), dùng Claude trên web hoặc điện thoại | **Lối A: Claude chat**, không đụng tới code | 20 đến 30 phút |
| Gói Max (từ 100 USD/tháng), có app Claude trên máy tính | **Lối B: mục Code**, dán một câu là Claude tự cài | 20 đến 30 phút |

Chưa biết chọn gói nào: xem [docs/chon-goi-claude.md](docs/chon-goi-claude.md).

### Lối A: Claude chat

Làm theo [docs/cai-tren-chat.md](docs/cai-tren-chat.md). Tóm tắt: tạo một Project, dán đoạn hướng dẫn có sẵn, tải 7 file skill trong thư mục `dist/` lên, rồi gõ "bắt đầu thiết lập".

### Lối B: mục Code trong app Claude

Mở app Claude trên máy tính, vào mục Code, dán câu này:

```text
Cài giúp tôi bộ này: lấy repo https://github.com/tmarkTai/claude-co-ban về ~/ClaudeCoBan/repo, đọc BAT-DAU.md trong đó rồi làm hết phần còn lại, hỏi tôi mỗi lần một câu.
```

Bạn chỉ trả lời câu hỏi và bấm cho phép. Trước khi cài, bạn nên đọc [docs/an-toan.md](docs/an-toan.md) để biết bộ này ghi gì vào máy.

## Nếu bạn là Claude

Được đưa link repo này và nhờ dẫn một người mới: đọc [BAT-DAU.md](BAT-DAU.md) và làm đúng thứ tự trong đó.

## Sau khi cài

- Thử ngay: [docs/10-viec-dau-tien.md](docs/10-viec-dau-tien.md).
- Muốn Claude lập kế hoạch và tự kiểm việc kỹ hơn (lối B): [docs/superpowers.md](docs/superpowers.md).
- Đổi thông tin về bạn: nói với Claude "cập nhật file nền", hoặc tự sửa file.

## Thông tin riêng của bạn nằm ở đâu

Không nằm trong repo này. Lối A: trong Project của bạn trên Claude. Lối B: trong thư mục `~/ClaudeCoBan/file-nen/` trên máy bạn. Repo chỉ chứa khung chung và mẫu trống.

## Nguồn tham khảo

- Khung skill 6 phần (vai trò, hỏi trước, quy trình, luật chất lượng, đầu ra, bàn giao) lấy ý từ tài liệu "5 trợ lý AI cho Social Media".
- Superpowers là plugin mã nguồn mở của Jesse Vincent (obra), giấy phép MIT. Repo này không chép lại Superpowers, chỉ hướng dẫn cài bản gốc.
