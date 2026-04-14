# 🚀 AI Agent Team — GitHub Copilot Integration

## Cấu trúc dự án

```
d:\DATN\agent_template\
│
├── .github/                          ← 🔗 TÍCH HỢP GITHUB COPILOT
│   ├── copilot-instructions.md       ← 🔄 Luật chung (TỰ ĐỘNG inject mọi chat)
│   │
│   ├── agents/                       ← 🤖 Custom Agents (chọn từ dropdown)
│   │   ├── tech-lead.agent.md        ← 🧑‍💼 Tech Lead
│   │   ├── pm-ba.agent.md            ← 📋 PM/BA
│   │   ├── architect.agent.md        ← 🏗️ Architect
│   │   ├── backend-dev.agent.md      ← 👨‍💻 Backend Dev
│   │   ├── frontend-dev.agent.md     ← 🎨 Frontend Dev
│   │   ├── code-reviewer.agent.md    ← 🔍 Code Reviewer
│   │   ├── tester.agent.md           ← 🧪 Tester
│   │   ├── devops.agent.md           ← 🔧 DevOps
│   │   └── tech-writer.agent.md      ← 📝 Tech Writer
│   │
│   └── prompts/                      ← 📐 Workflows (gõ / trong chat)
│       ├── planning.prompt.md        ← Phase 1: /planning
│       ├── architecture.prompt.md    ← Phase 2: /architecture
│       ├── setup.prompt.md           ← Phase 3: /setup
│       ├── development.prompt.md     ← Phase 4: /development
│       ├── code-review.prompt.md     ← Phase 5: /code-review
│       ├── deployment.prompt.md      ← Phase 6: /deployment
│       └── maintenance.prompt.md     ← Phase 7: /maintenance
│
├── .agents/                          ← 📋 Agent profiles & workflows gốc
│   ├── team/                         ← 👥 Chi tiết đội ngũ (reference)
│   └── workflows/                    ← 📐 Workflows gốc (reference)
│
└── docs/                             ← 📄 Output documents (tạo khi chạy)
    ├── PRD.md
    ├── backlog.md
    ├── sprint-plan.md
    ├── risk-assessment.md
    ├── architecture.md
    ├── database-design.md
    ├── api-specs/
    └── adr/
```
# Hướng Dẫn Sử Dụng Hệ Thống GitHub Copilot Agent — cho đố án tốt nghiệp : Uneti study -> mô hình (Modular Monolith)

## Tổng quan

Hệ thống gồm 3 thành phần chính hoạt động cùng nhìnhhau:

| Thành phần | File/Folder | Vai trò |
|------------|-------------|---------|
| **Luật cố định** | `.github/copilot-instructions.md` | Quy tắc coding, tech stack — tự động inject vào mọi chat |
| **Agents** | `.github/agents/*.agent.md` | Vai trò AI (Backend Dev, Frontend Dev, DevOps...) |
| **Prompts** | `.github/prompts/*.prompt.md` | Template workflow gõ bằng lệnh `/` |
| **Context** | `.agents/context/ACTIVE_CONTEXT.md` | Bộ nhớ task đang làm — cập nhật mỗi ngày |

---

## PHẦN 1: Mở Dự Án Đúng Cách

### Bước 1.1 — Luôn mở bằng file workspace

```bash
code /home/truongsonkmhd/DATN/datn.code-workspace
```
-Trong trường hợp có 3 folder riêng lẻ thì dùng workspace 
> ⚠️ **KHÔNG** mở từng folder riêng lẻ. Phải mở file `.code-workspace` thì Copilot mới nhận đủ 3 project (BE + FE + ML).
-> trong 3 project này chỉ cần 1 cái chứa các file .github/agents , .github/prompts , .agents/context
### Bước 1.2 — Kiểm tra workspace đã load đúng
example:
Ở góc dưới trái VS Code phải hiển thị: `datn (Workspace)`

Trong Explorer bên trái phải thấy 3 folder:
- `🖥️ Backend (Spring Boot)`
- `🎨 Frontend (React)`
- `🤖 ML Service (Python)`

**Cách tạo workspace và import mẫu này vào dự án**
ex: 
+)b1: Copy agents + prompts vào FE và ML <br>
+)b2: Tạo file datn.code-workspace trong folder gốc <br>
+)b3: Mở file datn.code-workspace

### Bước 1.3 — Reload nếu agents chưa hiện

`Ctrl+Shift+P` → gõ `Developer: Reload Window` → Enter

---

## PHẦN 2: Chọn Agent

### Bước 2.1 — Mở Copilot Chat

`Ctrl+Alt+I` hoặc click icon Copilot góc trên phải

### Bước 2.2 — Chọn Agent phù hợp

Click dropdown **`Agent ▾`** → chọn theo bảng sau:

| Agent | Khi nào dùng | Ví dụ |
|-------|-------------|-------|
| `backend-dev` | Code Java, API, Service, Repository | "Tạo endpoint lấy điểm học sinh" |
| `frontend-dev` | Code React, UI component, hook | "Tạo trang hiển thị Gradebook" |
| `architect` | Thiết kế DB, API spec, system design | "Thiết kế bảng Gradebook" |
| `ba` | Phân tích yêu cầu, user story | "Viết user story cho Gradebook" |
| `pm` | Sprint planning, task breakdown | "Chia task sprint này" |
| `tech-lead` | Review architecture, tech decision | "Nên dùng REST hay GraphQL?" |
| `code-reviewer` | Review code, security audit | "Review GradebookController.java" |
| `tester` | Viết unit test, integration test | "Viết test cho GradebookService" |
| `devops` | Docker, CI/CD, deploy | "Viết Dockerfile cho ML service" |

---

## PHẦN 3: Điền Task vào ACTIVE_CONTEXT

### Bước 3.1 — Mở file context của BE (nơi lưu chính)

```
UnetiStudyBee / .agents / context / ACTIVE_CONTEXT.md
```

### Bước 3.2 — Điền task muốn làm

```markdown
## 🎯 TASK HIỆN TẠI
Làm tính năng Gradebook: API lấy điểm học sinh theo lớp + bài thi

## ✅ ĐÃ HOÀN THÀNH
(để trống, sẽ điền dần)

## 🔄 ĐANG LÀM
- Bước: 1 | Mô tả: Tạo GradebookController | Trạng thái: IN_PROGRESS

## ⏭️ BƯỚC TIẾP THEO
1. Tạo GradebookController.java
2. Tạo GradebookService interface + impl
3. Tạo GradebookRepository với query lọc
4. Viết unit test
```

### Bước 3.3 — Lưu file (`Ctrl+S`)

---

## PHẦN 4: Làm Việc Với AI

### Bước 4.1 — Bắt đầu session

Trong Copilot Chat, gõ:
```
Đọc file .agents/context/ACTIVE_CONTEXT.md và bắt đầu làm task
```

AI sẽ tóm tắt lại task → hỏi xác nhận → bắt đầu code.

### Bước 4.2 — Dùng Prompt Workflow (gõ `/`)

Thay vì gõ câu hỏi dài, gõ `/` để chọn template có sẵn:

| Lệnh | Dùng khi | Kết quả |
|------|----------|---------|
| `/planning` | Bắt đầu feature mới | AI tạo PRD, User Stories, Sprint Plan |
| `/architecture` | Cần thiết kế DB/API | AI tạo schema, API spec |
| `/setup` | Tạo cấu trúc project | AI scaffold folder/file |
| `/development` | Đang code | AI implement từng bước |
| `/code-review` | Sau khi code xong | AI review, tìm bug, security |
| `/deployment` | Chuẩn bị deploy | AI viết Dockerfile, docker-compose |
| `/maintenance` | Bug fix, tối ưu | AI debug, refactor |

### Bước 4.3 — Kết hợp Agent + Prompt (hiệu quả nhất)

```
Ví dụ làm feature Gradebook:

1. Chọn agent: ba        → gõ /planning
   → AI tạo user story cho Gradebook

2. Chọn agent: architect → gõ /architecture  
   → AI thiết kế bảng DB, API endpoint

3. Chọn agent: backend-dev → gõ /development
   → AI code Controller, Service, Repository

4. Chọn agent: code-reviewer → gõ /code-review
   → AI review code vừa viết

5. Chọn agent: tester → hỏi "Viết unit test"
   → AI viết test

6. Chọn agent: devops → gõ /deployment
   → AI update docker-compose nếu cần
```

---

## PHẦN 5: Cập Nhật Context Sau Mỗi Bước

### Bước 5.1 — Sau mỗi bước xong, bảo AI cập nhật

```
xong bước này rồi, cập nhật ACTIVE_CONTEXT.md
```

AI sẽ tự sửa file, thêm vào:
```markdown
## ✅ ĐÃ HOÀN THÀNH
- [Bước 1]: Tạo GradebookController.java — File: `controller/GradebookController.java` ✅
```

### Bước 5.2 — Đóng VS Code bình thường

Không cần làm gì thêm. Context đã được lưu vào file.

---

## PHẦN 6: Hôm Sau Tiếp Tục

### Bước 6.1 — Mở workspace

```bash
code /home/truongsonkmhd/DATN/datn.code-workspace
```

### Bước 6.2 — Chọn đúng agent → gõ:

```
tiếp tục
```

AI sẽ đọc `ACTIVE_CONTEXT.md` → báo cáo tiến độ → hỏi "Làm bước tiếp theo chứ?"

---

## PHẦN 7: Khi Task Hoàn Thành

### Bước 7.1 — Bảo AI archive context

```
xong rồi, archive context đi
```

AI sẽ chạy lệnh:
```bash
mv .agents/context/ACTIVE_CONTEXT.md \
   .agents/context/archive/COMPLETED_2026-04-10_gradebook.md
```

### Bước 7.2 — Tạo ACTIVE_CONTEXT mới cho task tiếp

```
bắt đầu task mới: [mô tả task mới]
```

AI tạo file `ACTIVE_CONTEXT.md` mới → sẵn sàng cho task tiếp theo.

---

## PHẦN 8: Trigger Phrases Quan Trọng

| Bạn gõ | AI làm gì |
|--------|-----------|
| `tiếp tục` | Đọc context → tóm tắt → làm tiếp |
| `hôm qua làm gì rồi` | Báo cáo tiến độ từ context |
| `bắt đầu task: [X]` | Tạo/cập nhật context với task mới |
| `xong bước này rồi` | Cập nhật ✅ ĐÃ HOÀN THÀNH trong context |
| `xong rồi` / `done` | Archive context → tạo file mới |
| `có vấn đề gì không` | AI đọc context → báo các rủi ro |

---

## Câu Hỏi Thường Gặp

**Q: AI không đọc ACTIVE_CONTEXT?**
A: Nhắc lại: `"Đọc file .agents/context/ACTIVE_CONTEXT.md trước"`

**Q: Instructions theo loại file (.java, .ts, .py) có tự động không?**
A: Có — Copilot tự inject đúng instruction khi bạn đang edit file đó.




