#!/usr/bin/env python3
"""Dựng dashboard học từ file content.json.

Dùng:
  python3 build_dashboard.py content.json out.html [--keep-state old.html]
  python3 build_dashboard.py --index site_dir      # tạo trang mục lục cho thư mục site

--keep-state: lấy tiến độ và ghi chú (khối <script id="state">) từ bản đang chạy
và chèn vào bản mới, để người học không mất phần đã đánh dấu.
"""
import json, re, sys, os, html

HERE = os.path.dirname(os.path.abspath(__file__))
TEMPLATE = os.path.join(HERE, "..", "assets", "template.html")

THEMES = {
    "den-trang": "",
    "navy-vang": ":root{--ink:#16233A;--accent:#94713F;--done:#1E7A4F}",
    "xanh-la":   ":root{--ink:#12352A;--accent:#1E7A4F;--done:#1E7A4F}",
    "xanh-duong": ":root{--ink:#0F2747;--accent:#2C5FA8;--done:#1E7A4F}",
}
STATE_RE = re.compile(r'(<script id="state" type="application/json">)(.*?)(</script>)', re.S)


def fail(msg):
    sys.exit("LỖI: " + msg)


def validate(c):
    for k in ("slug", "title", "kicker", "lead", "sections"):
        if not c.get(k):
            fail(f"content.json thiếu trường '{k}'")
    if not re.fullmatch(r"[a-z0-9-]{2,40}", c["slug"]):
        fail("slug chỉ gồm chữ thường, số, gạch nối (ví dụ: ca-phe-rang-xay)")
    seen, n = set(), 0
    for s in c["sections"]:
        for k in ("id", "title", "sub", "items"):
            if k not in s:
                fail(f"phần '{s.get('title', '?')}' thiếu '{k}'")
        for it in s["items"]:
            for k in ("id", "t", "d"):
                if not it.get(k):
                    fail(f"mục trong phần '{s['title']}' thiếu '{k}'")
            if it["id"] in seen:
                fail(f"trùng id mục: {it['id']}")
            seen.add(it["id"]); n += 1
            for lk in it.get("l", []):
                if len(lk) != 2 or not str(lk[1]).startswith("http"):
                    fail(f"link sai định dạng ở mục {it['id']}: {lk}")
    for i, q in enumerate(c.get("quiz", [])):
        if not q.get("q") or len(q.get("o", [])) != 4:
            fail(f"câu hỏi test số {i + 1} phải có 'q' và đúng 4 lựa chọn trong 'o' (lựa chọn đầu tiên là đáp án đúng)")
        if not q.get("e"):
            fail(f"câu hỏi test số {i + 1} thiếu lời giải thích 'e'")
    return n


def build(content_path, out_path, keep_state=None):
    c = json.load(open(content_path, encoding="utf-8"))
    n = validate(c)
    t = open(TEMPLATE, encoding="utf-8").read()
    theme = THEMES.get(c.get("theme", "den-trang"))
    if theme is None:
        fail("theme phải là một trong: " + ", ".join(THEMES))
    if c.get("heading") == "sans":
        theme += ':root{--serif:"Be Vietnam Pro","Segoe UI",Roboto,Arial,sans-serif}'
    js = lambda v: json.dumps(v, ensure_ascii=False)
    sections = js(c["sections"]).replace("</", "<\\/")
    rep = {
        "__SECTIONS__": sections,
        "__QUIZ__": js(c.get("quiz", [])).replace("</", "<\\/"),
        "__PAGE_TITLE__": html.escape(c.get("page_title") or c["title"]),
        "__SLUG__": c["slug"],
        "__KICKER__": js(c["kicker"]),
        "__TITLE__": js(c["title"]),
        "__LEAD__": js(c["lead"]),
        "__HINT__": js(c.get("search_hint", "")),
        "__THEME_CSS__": theme + "\n" if theme else "",
    }
    for k, v in rep.items():
        t = t.replace(k, v)
    if keep_state:
        old = open(keep_state, encoding="utf-8").read()
        m = STATE_RE.search(old)
        if m:
            t = STATE_RE.sub(lambda mm: mm.group(1) + m.group(2) + mm.group(3), t, count=1)
    open(out_path, "w", encoding="utf-8").write(t)
    print(f"OK: {out_path} — {len(c['sections'])} phần, {n} mục, {len(c.get('quiz', []))} câu hỏi test")


def index(site_dir):
    rows = []
    for d in sorted(os.listdir(site_dir)):
        p = os.path.join(site_dir, d, "index.html")
        if os.path.isfile(p):
            src = open(p, encoding="utf-8").read()
            m = re.search(r"<title>(.*?)</title>", src, re.S)
            rows.append((d, m.group(1).strip() if m else d))
    items = "\n".join(f'<li><a href="/{html.escape(d)}/">{t}</a><span>/{html.escape(d)}</span></li>' for d, t in rows)
    page = f"""<!DOCTYPE html><html lang="vi"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Thư viện học</title><style>body{{margin:0;font-family:"Be Vietnam Pro","Segoe UI",Arial,sans-serif;color:#333;background:#fff}}
main{{max-width:680px;margin:0 auto;padding:48px 20px}}h1{{font-family:Georgia,serif;font-size:36px;color:#000;margin:0 0 6px}}p{{color:#757575;margin:0 0 28px}}
ul{{list-style:none;margin:0;padding:0}}li{{display:flex;justify-content:space-between;gap:12px;padding:16px 0;border-top:1px solid #e5e5e5}}
a{{color:#000;font-weight:600;text-decoration:none;font-size:17px}}span{{color:#757575;font-size:13px}}</style></head>
<body><main><h1>Thư viện học</h1><p>Các dashboard học chủ đề mới.</p><ul>
{items}
</ul></main></body></html>"""
    open(os.path.join(site_dir, "index.html"), "w", encoding="utf-8").write(page)
    print(f"OK: mục lục {len(rows)} chủ đề")


if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 2 and a[0] == "--index":
        index(a[1])
    elif len(a) >= 2:
        ks = a[a.index("--keep-state") + 1] if "--keep-state" in a else None
        build(a[0], a[1], ks)
    else:
        sys.exit(__doc__)
