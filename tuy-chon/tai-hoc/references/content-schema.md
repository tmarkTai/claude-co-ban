# Cấu trúc content.json

Bản mẫu đầy đủ: `assets/vi-du.json`.

```json
{
  "slug": "ca-phe-rang-xay",
  "title": "Học ngành cà phê rang xay",
  "page_title": "Tài học · Cà phê rang xay",
  "kicker": "Chuẩn bị mở quán",
  "lead": "Học tới đâu, đánh dấu tới đó.",
  "search_hint": "arabica, espresso",
  "theme": "den-trang",
  "heading": "serif",
  "quiz": [
    { "q": "Câu hỏi?", "o": ["Đáp án đúng", "Sai 1", "Sai 2", "Sai 3"], "e": "Lời giải thích ngắn." }
  ],
  "sections": [
    {
      "id": "tu1",
      "title": "Từ điển 1: khái niệm nền",
      "sub": "Một dòng mô tả phần này.",
      "note": false,
      "items": [
        { "id": "t01", "t": "Tên mục", "d": "Giải thích 1 đến 4 câu.", "l": [["Tên link", "https://..."]] }
      ]
    }
  ]
}
```

| Trường | Bắt buộc | Ghi chú |
|---|---|---|
| `slug` | có | Chữ thường, số, gạch nối. Dùng làm đường dẫn và khóa lưu tiến độ. Không đổi sau khi đã phát hành |
| `title` | có | Tiêu đề lớn trên trang |
| `page_title` | không | Tên tab trình duyệt và tên trong mục lục. Mặc định lấy `title` |
| `kicker` | có | Dòng nhỏ phía trên tiêu đề |
| `lead` | có | Một câu hướng dẫn dưới tiêu đề |
| `search_hint` | không | 2 đến 3 từ ví dụ cho ô tìm kiếm |
| `theme` | không | `den-trang`, `navy-vang`, `xanh-la`, `xanh-duong` |
| `heading` | không | `serif` (mặc định) hoặc `sans` |
| `sections[].id` | có | Ngắn, duy nhất. Ghi chú gắn theo id này |
| `sections[].note` | không | `true` nếu là phần người học tự soạn câu trả lời |
| `items[].id` | có | Duy nhất trong toàn trang. Tiến độ gắn theo id này, không đổi id của mục cũ |
| `items[].l` | không | Danh sách `[tên, url]`. Chỉ dùng link thật đã thấy khi tìm kiếm |
| `quiz[]` | nên có | `o` có đúng 4 lựa chọn, lựa chọn đầu tiên là đáp án đúng. `e` là lời giải thích. Từ 4 câu trở lên trang mới hiện nút test. Câu mới nối vào cuối |

Trong chuỗi văn bản dùng ngoặc kép cong “ ” thay cho ngoặc thẳng.
