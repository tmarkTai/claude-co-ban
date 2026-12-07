# Đưa dashboard lên web bằng Netlify

Chỉ làm khi người dùng nói rõ "đưa lên web" hoặc "deploy". Trước khi làm, nhắc họ: ai có link cũng xem được, kể cả ghi chú. Hỏi họ muốn đưa bản có ghi chú hay bản trắng.

## Người dùng chưa có tài khoản Netlify

Khi họ gõ "tạo tài khoản netlify":

1. Mở giúp trang https://www.netlify.com và chỉ nút đăng ký.
2. Họ tự chọn cách đăng ký, tự nhập email và mật khẩu, tự xác nhận email. Bạn không nhập thay và không hỏi mật khẩu.
3. Gói miễn phí đủ cho việc này. Không bấm nâng cấp, không nhập thẻ.
4. Xong, hỏi họ đã đăng nhập được chưa rồi mới đi tiếp.

## Chuẩn bị thư mục site

Netlify thay toàn bộ site bằng thư mục gửi lên. Vì vậy mỗi lần đưa lên phải gom đủ mọi chủ đề.

1. Tạo thư mục `site/`. Mỗi chủ đề nằm ở `site/<slug>/index.html`.
2. Bản trắng: thay nội dung khối `<script id="state" …>` bằng `{"done":{},"notes":{},"updated":0}`.
3. Chạy `python3 scripts/build_dashboard.py --index site` để tạo trang mục lục.

## Đưa lên

Chọn cách đầu tiên dùng được:

- **Có kết nối Netlify trong Claude:** dùng công cụ deploy của kết nối đó với thư mục `site`. Lần đầu tạo site mới, các lần sau dùng lại đúng site cũ.
- **Không có kết nối:** nén thư mục `site` rồi hướng dẫn họ kéo thả vào trang quản lý Netlify (mục thêm site mới bằng cách tải thư mục lên).

Xong, đưa họ link từng chủ đề.

## Lưu ý

- Trên web, tiến độ lưu theo từng thiết bị. Bản mở trong Claude mới đồng bộ giữa các máy.
- Gắn tên miền riêng: họ tự làm trong trang Netlify và nơi quản lý tên miền. Bạn chỉ hướng dẫn giá trị cần điền.
- Mỗi lần đưa lên đều cần họ đồng ý lại.
