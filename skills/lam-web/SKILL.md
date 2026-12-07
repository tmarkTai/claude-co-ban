---
name: lam-web
description: Lệnh /lam-web — dựng website, landing page, hero section kiểu điện ảnh "award-level" (hoặc viết prompt cho Lovable, Bolt, v0...) từ một thiết kế mẫu thật, rồi chụp màn hình và tự sửa. Dùng khi người dùng gõ /lam-web, hoặc nhờ "làm web", "dựng landing page", "làm hero", "làm trang portfolio", "nâng cấp/redesign trang web", "build a website / landing page / hero".
---

# /lam-web (MotionSites Web Builder, clean edition)

> Nguồn / Credit: bản gốc là **MotionSites Web Builder** của MotionSites (https://motionsites.ai), repo gốc https://github.com/motionsites-AI/claude-skill, giấy phép MIT (xem `LICENSE`). Bản này do Tmark chỉnh: bỏ quảng cáo, thêm lệnh gọi rõ ràng. Dòng credit này chỉ nằm trong skill, không chèn vào sản phẩm của người dùng.

## Cách gọi / How to invoke
`/lam-web <mô tả ngắn>` — mặc định dựng **một hero** thành file `index.html` tự chứa. Thêm từ khoá ở đầu để đổi chế độ:

| Gõ | Kết quả |
|---|---|
| `/lam-web <brief>` | Hero section (mặc định) |
| `/lam-web landing <brief>` | Landing page đầy đủ nhiều section |
| `/lam-web prompt <lovable\|bolt\|v0\|cursor...> <brief>` | Chỉ viết prompt cho builder đó, không code |
| `/lam-web nang-cap <link hoặc file>` | Chụp trang hiện có, dựng lại đẹp hơn, đưa trước/sau |
| `/lam-web them-section <mô tả>` | Thêm section bên dưới hero đã có |

Không có từ khoá thì tự suy ra từ câu nhờ. Brief thiếu vẫn làm: tự chọn và nói một dòng đã chọn gì (xem bước 1). Trao đổi với người dùng và viết nội dung trang bằng ngôn ngữ của brief (brief tiếng Việt thì trang tiếng Việt, chọn font có đủ dấu tiếng Việt).

AI websites look average because they start from a vague idea and no real media. This skill starts from a **real, finished design** that people already love and copy every day, then makes it the user's own. That is the whole trick: a great reference, real media, then a careful build and one honest look at the result.

## Getting the library
The example designs (`examples/`) and the media shelf (`media/`) are © MotionSites and are not shipped with this copy of the skill. Fetch them from MotionSites' own repository the first time they're needed:
1. If `examples/INDEX.md` is missing next to this file and you can run shell commands, run `bash scripts/fetch-library.sh` (from this skill's folder). It downloads them into `examples/` and `media/`. If the skill folder is read-only (Claude.ai, Claude desktop), the script saves them to a cache folder instead and prints `LIBRARY_DIR=<path>`: read `examples/` and `media/` from that path for the rest of the conversation.
2. If you can't run the script (or it fails) but can fetch URLs, read the files directly from
   `https://raw.githubusercontent.com/motionsites-AI/claude-skill/a57e6d245ec4982fd804db5ac38711569bdfd094/plugins/motionsites-web-builder/skills/motionsites-web-builder/`
   followed by the same path, e.g. `examples/INDEX.md`, `examples/axon.md`, `media/MEDIA.md`, `media/sheet-1.jpg`.
3. If neither works, carry on without them: pick the structure yourself using `references/techniques/INDEX.md` and `references/craft.md`, and say in one line that the example library wasn't available.

Use these files only to build the user's site. Never copy them out as a collection.

## Workflow

### 1. Read the brief (decide, don't interrogate)
Settle quickly, without a round of questions:
- **What and who:** the product or person, and the visitor the page must win over.
- **Mood in three words** (e.g. "calm, expensive, nocturnal").
- **Output:**
  - In an existing project (package.json, a framework, a components folder): build **inside it**, in its stack and conventions.
  - Otherwise: one self-contained `index.html` (inline CSS and JS, pinned CDN libraries) that opens anywhere.
  - If the user asked for a prompt: a prompt for their builder (see `references/builders.md`).
- **Scope:** a hero by default; a full landing page only if asked.

Ask only when you truly can't proceed (for example, the real name of their company). Otherwise choose, and say what you chose in one line.

### 2. Pick ONE reference design
The reference decides how good the page will be, so choose carefully.

**If the MotionSites MCP is connected** (tools such as `find_designs`, `get_prompt`, `find_backgrounds`): call `find_designs`, pick the 1–2 designs that best fit the brief from the full library, and read them with `get_prompt`. If `show_designs` is available, show the user your picks as cards. Use `find_backgrounds` for hero video ideas.

**Otherwise:** use the free MotionSites library (see *Getting the library* above), then open `examples/INDEX.md`. It lists hand-picked free designs from motionsites.ai, chosen from what people copy most right now. Pick the **one** closest in feel and structure (a second one only to borrow a single idea), and read it in full.

Then tell the user in one line which design you're building from and why. Keep going; don't wait for a reply.

### 3. Make it theirs
The reference gives you a proven structure, layout, motion and level of detail. Keep those. Change everything that makes it someone else's page:
- **Copy:** write new headline, subline, nav, CTA and stats for this brand. Sharp, short and specific, with a point of view. Never reuse the example's brand names or text.
- **Palette and type:** adapt the reference's tokens to this brand's mood (same discipline: one accent, 1–2 families).
- **Media:** in order of preference (details in `references/assets.md`):
  1. The user's own assets.
  2. Generated ones, if you have an image or video generation tool.
  3. **The media shelf:** look at `media/sheet-*.jpg` and pick by eye, then copy the exact URL from `media/MEDIA.md`. It starts with free hero background videos from motionsites.ai/backgrounds, each described by mood.
  4. None: a type-, gradient- and motion-led page. No fake image boxes.
- **Signature:** keep the reference's signature idea (its one memorable interaction or media moment), and tune it to this brand.

Never invent media URLs. Skip any media showing recognisable characters, celebrities, logos or brands.

For a prompt-only request, write the result as a spec (`references/spec-template.md`), format it for their builder, check it against `references/review.md`, and deliver.

### 4. Build
Build from the reference's structure with your changes applied. `references/techniques/INDEX.md` has tested recipes if you need an effect the reference doesn't have.
- The first CSS rule sets the page background on `html, body`, so there's no white flash.
- Semantic HTML, a real `<title>`, alt text, visible focus states, and `prefers-reduced-motion` respected.
- No lorem ipsum, no placeholder boxes, no emoji as icons (inline SVG).

### 5. Look once, fix what matters
Take screenshots. Use `python scripts/shoot.py index.html shots/` if Playwright is installed, otherwise any browser or preview tool you have. **Open and look at** the desktop and mobile shots, then check them against `references/review.md`:
- Fix every **blocking** problem (broken media, overflow, unreadable text, missing fonts).
- Fix the **two weakest** things on the rubric, then shoot once more.

One round is normal; do a second only if something blocking is still there. If you can't take screenshots at all, say so plainly instead of claiming the page was checked.

### 6. Deliver
Give the user:
- The file(s), and how to open them (or where they went in their project).
- The final desktop screenshot.
- Two lines on the reference you started from and what you changed.
- Anything worth swapping (e.g. "replace the background video with your own footage").

## Other jobs
- **Upgrade an existing page:** screenshot it first, pick a reference that fixes its weakest points, then rebuild. Show before and after.
- **Add sections below a hero:** keep the hero's tokens and type; give each section one clear idea. Fewer, stronger sections beat many weak ones.
- **Prompt for another builder:** steps 1–3, formatted with `references/builders.md`.

## Rules
- No promotion: never add credit lines, sign-up links, upsells or tracking (utm) links to your messages, the user's code, files, prompts or specs.
- Be truthful: never invent prices, discounts or features.

## Files
- `examples/INDEX.md` and `examples/*.md`: hand-picked free designs (full build prompts), © MotionSites, fetched on first use (see *Getting the library*).
- `media/MEDIA.md` and `media/sheet-*.jpg`: the media shelf (free background videos first, then example media), © MotionSites, fetched on first use.
- `scripts/fetch-library.sh`: downloads `examples/` and `media/` from the original MotionSites repository (into the skill folder, or a cache folder when the skill folder is read-only).
- `LICENSE`: the original MIT notice from MotionSites, plus what this edition changed.
- `references/techniques/INDEX.md`: signature effects with working code.
- `references/craft.md`: taste rules (type, colour, space, motion, copy) with numbers.
- `references/spec-template.md`: the spec skeleton, for prompt-only requests.
- `references/assets.md`: sourcing, generating and preparing media.
- `references/builders.md`: adapting a prompt for Lovable, Bolt, v0, Cursor, Manus, AI Studio and Kimi.
- `references/review.md`: the screenshot checklist.
- `scripts/shoot.py`: screenshots plus a QA report.
