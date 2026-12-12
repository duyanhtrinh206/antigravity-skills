# Ghi chú Plugin: Ponytail

- **Tên plugin:** `ponytail` (v5.4.0)
- **Nguồn gốc:** https://github.com/DietrichGebert/ponytail
- **Từ khóa tìm kiếm:** `tối giản`, `chống over-engineering`, `lazy senior dev`, `code gọn`, `review`, `audit`, `tiết kiệm token`, `nợ kỹ thuật`

---

## 1. Dùng để làm gì?

**Ponytail** đưa tư duy **"Senior Dev lười nhưng cực kỳ dày dạn kinh nghiệm"** (*Lazy Senior Dev*) vào AI agent với triết lý cốt lõi: **đoạn code tốt nhất là đoạn code không cần phải viết**.

Nó trị căn bệnh phổ biến của AI khi code là hay viết lan man, đẻ thêm abstraction/wrapper không ai hỏi, hoặc cài thêm thư viện ngoài cho vài dòng logic. Trước khi viết code mới, agent buộc phải ưu tiên theo thứ tự:
1. Tính năng đó có thực sự cần không?
2. Codebase có sẵn helper/component chưa?
3. Thư viện chuẩn hoặc tính năng gốc của trình duyệt/nền tảng làm được không?
4. Dependency đã cài sẵn làm được không?
5. Viết gọn 1 dòng rõ nghĩa được không?
6. Cuối cùng mới viết lượng code **tối thiểu nhưng đầy đủ** (không cắt validation, bảo mật, xử lý lỗi mất dữ liệu, accessibility và vẫn viết kèm test nhỏ cho logic rủi ro).

---

## 2. Danh sách 7 skill bên trong & tác dụng

| Skill / Lệnh | Tác dụng |
| :--- | :--- |
| `ponytail` (`/ponytail [lite\|full\|ultra\|off]`) | Skill chính. Bật chế độ code tối giản (`lite`: gợi ý cách gọn hơn; `full`: mặc định; `ultra`: phản biện lại yêu cầu thừa). |
| `ponytail-review` (`/ponytail-review`) | Review diff/commit/PR bằng cách đọc cả code liên quan ngoài diff (caller, luồng dữ liệu), soi bug, bảo mật, chịu tải, thiếu test và code thừa. |
| `ponytail-audit` (`/ponytail-audit`) | Quét chất lượng toàn bộ repo, vẽ luồng dữ liệu và xếp hạng việc cần sửa trước (*must fix* → *nice to have*). Chỉ báo cáo, không sửa code. |
| `ponytail-debt` (`/ponytail-debt`) | Gom toàn bộ comment `shortcut:` trong dự án thành bảng theo dõi nợ kỹ thuật để không quên nâng cấp sau này. |
| `ponytail-task-to-pr` (`/ponytail-task-to-pr`) | Tự động hóa từ mô tả/issue → branch/worktree → code + test → mở GitHub PR → review vòng lặp tới khi sạch (yêu cầu `git` + `gh` CLI). |
| `ponytail-gain` (`/ponytail-gain`) | Hiển thị số liệu benchmark tiết kiệm dòng code/token/thời gian của Ponytail. |
| `ponytail-help` (`/ponytail-help`) | Bảng tra cứu nhanh các lệnh và mức độ của Ponytail. |

---

## 3. Phù hợp với dự án & bài tập nào?

### Rất phù hợp
- **Dự án thực tế (Web, API, Fullstack, CLI, MVP, Side-project):** Code gọn, dễ đọc, ít dependency, tiết kiệm token và thời gian.
- **Đồ án môn học / Bài tập lớn cần đi thuyết trình/bảo vệ:** AI không sinh hàng trăm dòng boilerplate khó giải thích; code ngắn, sát trọng tâm nên rất dễ nắm bắt.
- **Bảo trì, sửa bug, refactor codebase cũ:** Ép AI đọc kỹ caller trước khi sửa và dùng lại đồ có sẵn thay vì viết trùng lặp. `ponytail-audit` cực tốt để dọn rác và tìm lỗi ẩn.
- **Làm việc nhóm có GitHub PR:** Dùng `ponytail-review` tự kiểm tra kỹ trước khi tạo/merge PR.

### Ít phù hợp (nên tắt hoặc nêu rõ ràng buộc đề bài)
- **Bài tập thuật toán, DSA, Hệ điều hành, Compiler** yêu cầu *tự cài đặt từ đầu* (Ponytail sẽ ưu tiên gọi hàm thư viện chuẩn).
- **Bài tập chấm điểm kiến trúc / Design Pattern bắt buộc** (VD: bài nhỏ nhưng giảng viên bắt buộc tách nhiều tầng, Clean Architecture, Factory/Strategy Pattern).
- **Bài tập UI/UX yêu cầu custom giao diện cầu kỳ** (Ponytail ưu tiên dùng control gốc của HTML/trình duyệt như `<input type="date">`).

---

## 4. Ưu điểm & Nhược điểm

### Ưu điểm
- Nhẹ, nhanh, tiết kiệm đáng kể token và thời gian phản hồi.
- Giảm mạnh tình trạng code phình to, thừa thãi nhưng vẫn giữ nguyên kỷ luật về bảo mật, validation và test cho logic rủi ro.
- `ponytail-review` và `ponytail-audit` rất thực tế, chỉ rõ hậu quả nếu không sửa.

### Nhược điểm & Lưu ý
- Trên Antigravity không có thanh hiển thị `band` (tính năng riêng của Claude Code) và không tự lưu nhớ cấp độ `lite/full/ultra` qua phiên mới.
- Có thể hơi "tiết kiệm quá mức" nếu yêu cầu của bạn muốn thử nghiệm kiến trúc mở rộng dài hạn ngay từ đầu.
- Hiện chỉ cài 7 skill (không kèm rule luôn bật `AGENTS.md`) nên sẽ không tự ép vào mọi bài tập nếu bạn không gọi.
