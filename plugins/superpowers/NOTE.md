# Ghi chú Plugin: Superpowers

- **Tên plugin:** `superpowers` (v7.1.0)
- **Nguồn gốc:** https://github.com/obra/superpowers
- **Từ khóa tìm kiếm:** `brainstorming`, `planning`, `subagent`, `git worktree`, `TDD`, `systematic debugging`, `tự trị`, `autonomous`, `refactor lớn`, `writing-skills`

---

## 1. Dùng để làm gì?

**Superpowers** (do Jesse Vincent / Prime Radiant xây dựng) là một **phương pháp luận lập trình tự trị và kỷ luật cao** cho AI coding agent.

Khi bạn giao một yêu cầu xây tính năng, Superpowers ngăn AI nhảy vào viết code ngay mà dẫn qua một dây chuyền khép kín:
`Brainstorming (Chốt thiết kế) → Writing Plans (Kế hoạch cực chi tiết) → Git Worktree (Cách ly nhánh) → Subagent-Driven Development (Mỗi task 1 subagent mới + reviewer 2 lớp) → Strict TDD → Verification → Finishing Branch`

Điểm mạnh nổi bật nhất của Superpowers là **khả năng chạy tự trị dài hơi theo kế hoạch** và **debug truy tìm nguyên nhân gốc cực kỳ bài bản**.

---

## 2. Danh sách 15 skill bên trong & tác dụng

### Lên ý tưởng & Kế hoạch
- `brainstorming`: Phỏng vấn làm rõ ý đồ thật sự trước khi code, viết tài liệu thiết kế từng phần dễ đọc (có cả chế độ visual companion trực quan).
- `writing-plans`: Tách thiết kế thành các task siêu nhỏ kèm đường dẫn file cụ thể và bước kiểm chứng.

### Thực thi & Cộng tác Subagent
- `using-git-worktrees`: Tạo workspace độc lập trên nhánh mới, cài môi trường và kiểm tra baseline test sạch.
- `subagent-driven-development`: Giao mỗi task cho 1 subagent tươi mới, review cả mức độ khớp spec lẫn chất lượng code sau từng task (chất lượng cao nhất).
- `executing-plans`: Thực thi toàn bộ kế hoạch trong cùng phiên chat và review 1 lần cuối nhánh (tiết kiệm token hơn).
- `dispatching-parallel-agents`: Chạy nhiều subagent song song cho các công việc độc lập.
- `requesting-code-review` & `receiving-code-review`: Chuẩn bị review và xử lý phản hồi review có kỷ luật.
- `finishing-a-development-branch`: Kiểm tra toàn bộ test, đề xuất merge/tạo PR và dọn worktree.

### Test & Debug chuyên sâu
- `test-driven-development`: Ép quy trình Red–Green–Refactor nghiêm ngặt (không viết code trước khi có test fail).
- `systematic-debugging`: Quy trình debug 4 pha truy tìm nguyên nhân gốc (*root-cause tracing, defense-in-depth, condition-based waiting*), cấm sửa mò.
- `verification-before-completion`: Bắt buộc chạy lệnh kiểm chứng thực tế trước khi được phép báo hoàn thành.

### Meta & Tự tạo skill
- `using-superpowers`: Bộ điều phối kích hoạt đúng skill theo từng giai đoạn.
- `writing-skills`: Hướng dẫn tự viết và kiểm thử skill mới theo đúng chuẩn.
- `diagnosing-superpowers`: Đọc log phiên làm việc để chẩn đoán nếu phiên chat có lỗi quy trình.

---

## 3. Phù hợp với dự án & bài tập nào?

### Rất phù hợp
- **Tính năng lớn, phức tạp, nhiều file hoặc refactor hệ thống khó:** Phù hợp khi bạn muốn chốt thiết kế rõ ràng từ đầu rồi giao AI + subagent tự chạy nhiều bước liên tục với kiểm soát chất lượng nghiêm ngặt.
- **Dự án đã có Git và hệ thống test tự động (hoặc làm theo TDD chuẩn):** Tận dụng tối đa Git Worktree, TDD và Subagent review.
- **Sửa những bug "khoai", khó tái hiện, dễ tái phát:** Skill `systematic-debugging` thuộc nhóm hiệu quả nhất để tìm tận gốc nguyên nhân.
- **Khi bạn muốn học cách tự viết skill mới cho Antigravity:** Skill `writing-skills` cực kỳ chất lượng.

### Ít phù hợp
- **Bài tập nhỏ, sửa nhanh vài dòng, deadline gấp:** Dây chuyền Brainstorm → Plan → Worktree → Subagent → TDD rất nặng quy trình và tốn nhiều token/thời gian.
- **Dự án không dùng Git hoặc không có test runner** (VD: bài tập HTML/CSS tĩnh, nộp 1 file code đơn lẻ).
- **Nhu cầu audit chuyên sâu Web Production** (Core Web Vitals, WCAG Accessibility, OWASP Security, CI/CD, Observability): Nên chuyển sang dùng `agent-skills` thay vì `superpowers`.

---

## 4. Ưu điểm & Nhược điểm

### Ưu điểm
- Kỷ luật rất chặt, hạn chế tối đa tình trạng AI làm ẩu, quên yêu cầu hay báo "xong rồi" khi thực tế còn lỗi.
- Cơ chế subagent mới cho từng task giúp tránh loãng ngữ cảnh khi làm task dài.
- Hỗ trợ rất tốt cho Antigravity (có sẵn cấu hình và logo riêng).

### Nhược điểm & Lưu ý
- **Tốn nhiều token và thời gian** nhất trong 3 bộ skill (do chạy nhiều bước thiết kế, plan và subagent review).
- **Mặc định để `disabled: true` trong `plugin.json`** để tránh xung đột với `agent-skills`. Khi nào muốn dùng `superpowers`, hãy **bật `superpowers` và tắt `agent-skills`** trong trang quản lý Plugins của Antigravity.
