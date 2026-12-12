# Ghi chú Plugin: Addy's Agent Skills

- **Tên plugin:** `agent-skills` (v0.6.19)
- **Nguồn gốc:** https://github.com/addyosmani/agent-skills
- **Từ khóa tìm kiếm:** `SDLC`, `spec`, `PRD`, `TDD`, `web`, `frontend`, `API`, `bảo mật`, `OWASP`, `hiệu năng`, `Core Web Vitals`, `accessibility`, `WCAG`, `code review`, `CI/CD`, `production`

---

## 1. Dùng để làm gì?

**Addy's Agent Skills** (do Addy Osmani — Engineering Lead tại Google xây dựng) là bộ quy trình kỹ thuật phần mềm chuẩn **production**, lấy cảm hứng từ văn hóa kỹ thuật của Google (*Software Engineering at Google*).

Nó phủ kín toàn bộ **6 giai đoạn vòng đời phần mềm (SDLC)** từ lúc chốt ý tưởng đến khi đưa lên production:
`Define (Spec/PRD) → Plan → Build (TDD/UI/API) → Verify (Debug/DevTools) → Review (Security/Perf/A11y) → Ship (CI/CD/Observability)`

Mỗi skill đều có **bước kiểm chứng bắt buộc (Verification gate)** và **bảng chống viện cớ (Anti-rationalization)** để ngăn AI bỏ qua test hay bước kiểm tra.

---

## 2. Thành phần bên trong (26 Skill + 5 Chuyên gia + 7 Checklist)

### 26 Skill theo giai đoạn
- **Điều phối:** `using-agent-skills`
- **Define (Làm rõ yêu cầu):** `interview-me`, `idea-refine`, `spec-driven-development`, `constraint-driven-development`
- **Plan (Lên kế hoạch):** `planning-and-task-breakdown`
- **Build (Xây dựng):** `incremental-implementation`, `test-driven-development`, `frontend-ui-engineering`, `api-and-interface-design`, `source-driven-development`, `doubt-driven-development`, `context-engineering`
- **Verify (Kiểm chứng & Debug):** `browser-testing-with-devtools`, `debugging-and-error-recovery`
- **Review (Kiểm soát chất lượng):** `code-review-and-quality`, `code-simplification`, `security-and-hardening`, `performance-optimization`, `accessibility-engineering`
- **Ship (Triển khai & Tài liệu):** `git-workflow-and-versioning`, `ci-cd-and-automation`, `documentation-and-adrs`, `observability-and-instrumentation`, `deprecation-and-migration`, `shipping-and-launch`

### 5 Subagent chuyên gia (`agents/`)
- `code-reviewer`: Review 5 trục (đúng đắn, dễ đọc, kiến trúc, bảo mật, hiệu năng).
- `test-engineer`: Chiến lược test, độ phủ và kiểm chứng.
- `security-auditor`: Quét lỗ hổng, threat modeling, chuẩn OWASP.
- `web-performance-auditor`: Audit Core Web Vitals & tốc độ web.
- `accessibility-auditor`: Audit chuẩn khả năng tiếp cận WCAG 2.2 AA.

### 7 Checklist tham chiếu (`references/`)
- `definition-of-done.md`, `testing-patterns.md`, `security-checklist.md`, `performance-checklist.md`, `accessibility-checklist.md`, `observability-checklist.md`, `orchestration-patterns.md`.

---

## 3. Phù hợp với dự án & bài tập nào?

### Rất phù hợp
- **Dự án Web / Frontend / Fullstack chuyên nghiệp & Đồ án tốt nghiệp:** Cực mạnh về UI, API, hiệu năng Web (Core Web Vitals), Accessibility (WCAG 2.2 AA), bảo mật (OWASP) và debug qua Chrome DevTools.
- **Bài tập lớn môn Công nghệ phần mềm, Kiểm thử phần mềm, Đảm bảo chất lượng:** Có sẵn quy trình viết Spec/PRD, phân rã task, TDD, viết ADR (Architecture Decision Records) giúp vừa code tốt vừa có tài liệu chuẩn làm báo cáo.
- **Dự án xây mới từ đầu (Greenfield) cần bài bản:** Giữ chốt duyệt của con người (human checkpoint) ở từng giai đoạn, tránh AI tự ý đi sai hướng.
- **Làm việc nhóm:** Chuẩn hóa quy trình review, Git commit, Definition of Done và các checklist kiểm tra chung.

### Ít phù hợp
- **Bài tập nhỏ, bài lab 1–2 file, script tiện ích nhanh, bài tập thuật toán ngắn:** Quy trình đầy đủ sẽ rườm rà và tốn nhiều lượt trao đổi không cần thiết.
- **Dự án không thuộc mảng Web / Production Service** *(VD: notebook ML thử nghiệm nhanh, bài tập C/C++ cơ bản)*: Nhiều skill chuyên sâu về Web/CI-CD/Observability sẽ không dùng tới.

---

## 4. Ưu điểm & Nhược điểm

### Ưu điểm
- Bao phủ **rộng nhất** toàn bộ vòng đời phần mềm, đặc biệt xuất sắc ở mảng Web, Bảo mật, Hiệu năng và Accessibility.
- Có tới 5 chuyên gia review độc lập và bộ checklist rất giá trị.
- Cân bằng tốt giữa kiểm soát của người dùng (checkpoint từng bước) và tính kỷ luật của AI.

### Nhược điểm & Lưu ý
- Số lượng skill lớn (26 skill), nên chỉ bật khi làm dự án vừa/lớn để tránh làm rối ngữ cảnh chọn skill.
- **Không nên bật song song với `superpowers`** trong cùng một phiên làm việc vì cả hai đều có meta-skill điều phối và skill trùng vai trò (như `test-driven-development`).
- Trên Antigravity, gọi trực tiếp tên skill (ví dụ `spec-driven-development`, `code-review-and-quality`, `security-and-hardening`) thay vì các lệnh tắt `.toml` cũ.
