# Kho Skill & Plugin Cá Nhân cho Antigravity

Kho lưu trữ tập trung các bộ skill/plugin dùng cho **Google Antigravity**, được tách riêng từng plugin để dễ quản lý, tra cứu và cài đặt 1 lượt mỗi khi đổi thiết bị.

---

## Mục lục nhanh các Plugin

| Plugin | Số lượng | Triết lý chính | Phù hợp nhất với | Ghi chú chi tiết |
| :--- | :--- | :--- | :--- | :--- |
| **`ponytail`** | 7 skills | **Tối giản hết mức** (*Lazy Senior Dev*) | Sửa bug gọn, dự án vừa/nhỏ, đồ án dễ bảo vệ, chống AI over-engineering | [plugins/ponytail/NOTE.md](plugins/ponytail/NOTE.md) |
| **`agent-skills`** | 26 skills + 5 personas + 7 checklists | **Chuẩn hóa toàn bộ SDLC** (Google Engineering Practices) | Dự án Web/Fullstack bài bản, đồ án lớn, audit Security/WebPerf/A11y/UI | [plugins/agent-skills/NOTE.md](plugins/agent-skills/NOTE.md) |
| **`superpowers`** *(tắt mặc định)* | 15 skills | **Tự trị sâu theo dây chuyền kỷ luật** (Brainstorm → Plan → Subagent → TDD) | Tính năng lớn/khó, refactor sâu, bug hóc búa, dự án có Git + test tự động | [plugins/superpowers/NOTE.md](plugins/superpowers/NOTE.md) |

> **Lưu ý quan trọng khi bật plugin:**
> **Không nên bật song song `agent-skills` và `superpowers` cùng lúc** vì cả hai đều có bộ điều phối riêng và có skill trùng tên (`test-driven-development`). Mặc định `superpowers` được đặt `"disabled": true` — khi muốn dùng `superpowers`, hãy mở trang Plugins trong Antigravity, tắt `agent-skills` rồi bật `superpowers`.

---

## Cài đặt 1 lượt trên thiết bị mới

### Cách 1: Chạy script cài nhanh

**Trên Windows (PowerShell):**
```powershell
git clone https://github.com/duyanhtrinh206/antigravity-skills.git
cd antigravity-skills
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**Trên macOS / Linux:**
```bash
git clone https://github.com/duyanhtrinh206/antigravity-skills.git
cd antigravity-skills
bash ./install.sh
```

*(Muốn cài lẻ 1 hoặc vài plugin thôi thì truyền thêm tên, ví dụ: `.\install.ps1 ponytail` hoặc `bash ./install.sh ponytail agent-skills`)*

### Cách 2: Nhờ trực tiếp Antigravity cài giúp
Trên thiết bị mới, chỉ cần mở Antigravity và nhắn:
> *"Hãy clone repo `https://github.com/duyanhtrinh206/antigravity-skills.git` và copy các plugin trong thư mục `plugins/` vào `~/.gemini/config/plugins/` giúp tôi."*

---

## Cấu trúc thư mục

```text
.
├── README.md                 # Bảng tra cứu nhanh và hướng dẫn cài 1 lượt
├── install.ps1               # Script cài nhanh cho Windows
├── install.sh                # Script cài nhanh cho macOS / Linux
└── plugins/
    ├── ponytail/             # Plugin Ponytail + NOTE.md
    ├── agent-skills/         # Plugin Addy's Agent Skills + NOTE.md
    └── superpowers/          # Plugin Superpowers + NOTE.md
```
