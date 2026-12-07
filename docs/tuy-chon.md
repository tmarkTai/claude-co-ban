# Skill tùy chọn

Không cài sẵn. Cài khi bạn cần.

## tai-hoc: dashboard tự học một chủ đề mới

Bạn sắp học một ngành mới, chuẩn bị phỏng vấn, hoặc sắp bán một sản phẩm chưa quen. Skill này dựng cho bạn một trang học: nội dung có link nguồn, đánh dấu tiến độ, ghi chú, và bài test 10 câu.

### Cài

Gõ với Claude:

```text
cài tai-hoc
```

- **Lối B (mục Code):** Claude chạy `bash ~/ClaudeCoBan/repo/scripts/cai-tuy-chon.sh tai-hoc`. Mở phiên mới để dùng.
- **Lối A (Claude chat):** Claude chỉ bạn tải file [dist/tuy-chon/tai-hoc.skill](../dist/tuy-chon/tai-hoc.skill) về rồi thêm vào mục Skills trong phần cài đặt, giống 7 skill đầu.

### Dùng

```text
/tai-hoc tôi cần học về [ngành hoặc sản phẩm] để [mục đích]
```

Claude hỏi bạn hai câu rồi mới dựng. Trang học dùng được ngay trong Claude, không cần Netlify.

### Đưa trang học lên web (không bắt buộc)

Chỉ cần khi bạn muốn gửi trang cho người khác xem bằng một đường link. Cần một tài khoản Netlify, gói miễn phí là đủ. Gõ:

```text
tạo tài khoản netlify
```

Claude mở trang đăng ký và chỉ từng bước. Bạn tự nhập email và mật khẩu, Claude không nhập thay. Có tài khoản rồi, gõ:

```text
đưa lên web
```

Trang trên web là trang công khai, ai có link cũng xem được. Claude sẽ hỏi bạn muốn đưa bản có ghi chú hay bản trắng.
