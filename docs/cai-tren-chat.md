# Lối A: cài trên Claude chat

Dành cho người dùng Claude trên web hoặc điện thoại, gói Pro trở lên. Không cần mở Terminal, không đụng tới code. Mất 20 đến 30 phút.

Tên nút trong Claude có thể đổi theo thời gian. Không thấy đúng tên thì tìm mục có ý nghĩa tương tự, hoặc hỏi thẳng Claude "tôi tạo Project ở đâu".

## Bước 1: Tải 7 file skill về máy

Vào thư mục [dist/](../dist) của repo này, tải 7 file có đuôi `.skill`.

## Bước 2: Thêm skill vào Claude

Mở phần cài đặt của Claude, tìm mục Skills, tải lần lượt 7 file lên và bật chúng.

Tài khoản của bạn không có mục này: bỏ qua bước 2. Bộ cài vẫn chạy được nhờ bước 3 và 4, chỉ thiếu vài thói quen làm việc tốt.

## Bước 3: Tạo một Project

1. Tạo Project mới, đặt tên "Trợ lý của tôi" hoặc tên bạn thích.
2. Mở file [huong-dan-project.md](huong-dan-project.md), chép toàn bộ phần trong khung.
3. Dán vào ô hướng dẫn (Instructions) của Project.

## Bước 4: Để Claude phỏng vấn bạn

Mở một chat mới trong Project đó và gõ:

```text
bắt đầu thiết lập
```

Claude hỏi bạn từng câu. Trả lời ngắn cũng được, không biết thì nói "bỏ qua". Xong, Claude đưa lại 7 file nền.

## Bước 5: Lưu 7 file nền vào Project

Thêm 7 file đó vào phần tài liệu (Knowledge) của Project. Từ giờ mọi chat trong Project này đều biết bạn là ai.

## Bước 6: Bật bộ nhớ và kết nối (không bắt buộc)

- Bật bộ nhớ trong phần cài đặt để Claude nhớ dần cách bạn làm việc.
- Kết nối Gmail, Lịch, Drive nếu bạn muốn Claude đọc thư và lịch giúp. Bạn tự đăng nhập, Claude không cần mật khẩu của bạn.

## Bước 7: Thử ngay

Mở [10-viec-dau-tien.md](10-viec-dau-tien.md) và chọn một việc.

## Khi muốn đổi thông tin

Gõ "cập nhật file nền" trong Project. Claude hỏi bạn muốn đổi gì và đưa lại file mới để bạn thay vào.
