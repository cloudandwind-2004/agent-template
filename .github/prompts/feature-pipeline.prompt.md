---
description: "🚀 Feature Pipeline — PM → BA → Tech Lead → Dev → Test. Mỗi agent có INPUT/OUTPUT file rõ ràng."
agent: "agent"
---

# 🚀 Feature Development Pipeline

> **Luồng:** `@pm` ⏸️ → `@ba` ⏸️ → `@tech-lead` ⏸️ → `@backend-dev` + `@frontend-dev` 🤖 → `@code-reviewer` 🤖 → `@tester` 🤖
> **Nguồn task:** `.agents/context/ACTIVE_CONTEXT.md`
> **Handoff files:** `.agents/handoff/` — nơi các agent trao đổi deliverables

---

## 📁 Luồng file giữa các agent

```
ACTIVE_CONTEXT.md
       │
       ▼
┌─────────────┐  PM_BRIEF_[ID].md   ┌──────────┐  TECH_SPEC_[ID].md  ┌─────────────┐
│    @pm      │ ──────────────────►  │   @ba    │ ──────────────────►  │ @tech-lead  │
│   ⏸️ STOP   │                      │  ⏸️ STOP  │                     │   ⏸️ STOP    │
└─────────────┘                      └──────────┘                     └──────┬──────┘
                                                                             │
                                                               TASK_PLAN_[ID].md
                                                                             │
                                                        ┌────────────────────┤
                                                        ▼                    ▼
                                                 ┌──────────────┐   ┌──────────────┐
                                                 │ @backend-dev │   │@frontend-dev │
                                                 │   🤖 AUTO     │   │   🤖 AUTO     │
                                                 └──────┬───────┘   └──────┬───────┘
                                                        │                  │
                                              BE_DONE_[ID].md    FE_DONE_[ID].md
                                                        │                  │
                                                        └────────┬────────┘
                                                                 ▼
                                                         ┌──────────────┐
                                                         │@code-reviewer│
                                                         │   🤖 AUTO    │
                                                         └──────┬───────┘
                                                                │
                                                      REVIEW_REPORT_[ID].md
                                                                │
                                                                ▼
                                                         ┌──────────────┐
                                                         │   @tester    │
                                                         │   🤖 AUTO    │
                                                         └──────┬───────┘
                                                                │
                                                      TEST_REPORT_[ID].md
                                                                │
                                                                ▼
                                                        ACTIVE_CONTEXT.md
                                                        (cập nhật kết quả)
```

---

## BƯỚC 0: ĐỌC CONTEXT

1. Đọc `.agents/context/ACTIVE_CONTEXT.md` → lấy task hiện tại
2. Xác định TASK_ID (vd: `TASK-001`)
3. Kiểm tra `.agents/handoff/` xem đã có file nào chưa → biết pipeline đang ở phase nào
4. Nếu tất cả task đã xong → hỏi user có task mới không

**Cách xác định phase hiện tại:**
- Chưa có file nào → bắt đầu từ Phase 1 (PM)
- Có `PM_BRIEF_[ID].md` → bắt đầu từ Phase 2 (BA)
- Có `TECH_SPEC_[ID].md` → bắt đầu từ Phase 3 (Tech Lead)
- Có `TASK_PLAN_[ID].md` → bắt đầu từ Phase 4 (Dev)
- Có `BE_DONE_[ID].md` / `FE_DONE_[ID].md` → bắt đầu từ Phase 5 (Code Review)
- Có `REVIEW_REPORT_[ID].md` → bắt đầu từ Phase 6 (Test)

---

## PHASE 1: PM — `@pm` ⏸️ CẦN CONFIRM

**Đọc:** `ACTIVE_CONTEXT.md`, `PROJECT_OVERVIEW.md`, `WORK_HISTORY.md`
**Tạo:** `.agents/handoff/PM_BRIEF_[TASK_ID].md`

1. Phân tích task → scope, đối tượng, module ảnh hưởng
2. Viết PM Brief bao gồm **Acceptance Criteria** cụ thể
3. **⏸️ DỪNG — hỏi user confirm** scope + acceptance criteria
4. User OK → lưu file PM Brief
5. Thông báo: "PM Brief đã lưu → @ba tiếp nhận"

---

## PHASE 2: BA — `@ba` ⏸️ CẦN CONFIRM

**Đọc:** `.agents/handoff/PM_BRIEF_[TASK_ID].md`, source code liên quan
**Tạo:** `.agents/handoff/TECH_SPEC_[TASK_ID].md`

1. Đọc PM Brief → hiểu scope + acceptance criteria
2. Đọc source code → thiết kế DB, API, business logic
3. Lập danh sách toàn bộ files cần tạo/sửa (BE + FE)
4. **⏸️ DỪNG — hỏi user confirm** thiết kế
5. User OK → lưu file Tech Spec
6. Thông báo: "Tech Spec đã lưu → @tech-lead review"

---

## PHASE 3: TECH LEAD — `@tech-lead` ⏸️ CẦN CONFIRM

**Đọc:** `.agents/handoff/TECH_SPEC_[TASK_ID].md`, `.agents/handoff/PM_BRIEF_[TASK_ID].md`, source code
**Tạo:** `.agents/handoff/TASK_PLAN_[TASK_ID].md`

1. Review Tech Spec: security, performance, SOLID (thực dụng), feasibility
2. Nếu spec có vấn đề → feedback rõ ràng, trả lại @ba
3. Nếu spec ổn → phân task cụ thể cho BE và FE
4. Mỗi BE task kèm **unit test cases yêu cầu**
5. **⏸️ DỪNG — hỏi user confirm** task breakdown
6. User OK → lưu file Task Plan
7. Thông báo: "Task Plan đã lưu → @backend-dev và @frontend-dev bắt đầu"

---

## PHASE 4: DEV — `@backend-dev` + `@frontend-dev` 🤖 TỰ ĐỘNG

> **KHÔNG hỏi confirm.** Tự động code theo Task Plan đã duyệt.

### Backend (`@backend-dev`):
**Đọc:** `.agents/handoff/TASK_PLAN_[TASK_ID].md` (phần Backend Tasks)
**Tạo:** Source code + Unit Tests + `.agents/handoff/BE_DONE_[TASK_ID].md`

1. Implement theo thứ tự: Model → Repository → DTO → Mapper → Service → Controller
2. **Viết Unit Tests** cho mỗi Service method
3. Chạy `./mvnw compile -q` → FAIL thì tự sửa
4. Chạy `./mvnw test -q` → **PHẢI PASS** mới được báo done
5. Tạo file `BE_DONE_[TASK_ID].md`

### Frontend (`@frontend-dev`) — nếu có:
**Đọc:** `.agents/handoff/TASK_PLAN_[TASK_ID].md` (phần Frontend Tasks)
**Tạo:** Source code + `.agents/handoff/FE_DONE_[TASK_ID].md`

1. Implement: Types → Service → Components → Pages
2. Xử lý Loading/Error/Empty states
3. Chạy `npm run build` → PHẢI PASS mới được báo done
4. Tạo file `FE_DONE_[TASK_ID].md`

---

---

## PHASE 5: CODE REVIEW — `@code-reviewer` 🤖 TỰ ĐỘNG

> **KHÔNG hỏi confirm.** Soi lỗi logic và security.

**Đọc:** `BE_DONE_[ID].md`, `FE_DONE_[ID].md`, source code
**Tạo:** `.agents/handoff/REVIEW_REPORT_[TASK_ID].md`

1. Đọc code thay đổi dựa trên file list
2. Check checklist: Security, Correctness, Performance, Maintainability
3. Tạo Review Report với verdict: ✅ APPROVE hoặc ❌ REJECT (trả lại Phase 4)

---

## PHASE 6: TEST — `@tester` 🤖 TỰ ĐỘNG

> **KHÔNG hỏi confirm.** Tự động verify.

**Đọc:** `.agents/handoff/BE_DONE_[TASK_ID].md`, `.agents/handoff/FE_DONE_[TASK_ID].md`, `REVIEW_REPORT_[TASK_ID].md`, source code
**Tạo:** `.agents/handoff/TEST_REPORT_[TASK_ID].md`

1. Compile check: `./mvnw compile -q`
2. **Unit tests: `./mvnw test -q`** → PHẢI PASS mới verdict PASS
3. Verify acceptance criteria từ Task Plan
4. Tạo Test Report với verdict: ✅ PASS hoặc ❌ FAIL

**Nếu PASS:**
- Cập nhật `ACTIVE_CONTEXT.md` → task chuyển sang `✅ ĐÃ HOÀN THÀNH`
- Báo user: "Task [X] DONE ✅"

**Nếu FAIL:**
- Ghi issues + action items
- Trả lại dev sửa → quay lại Phase 4

---

## 🔧 Cách chạy

```
/feature-pipeline                    → Chạy task tiếp theo từ ACTIVE_CONTEXT
/feature-pipeline task 1             → Chạy task cụ thể
"skip PM, chạy BA cho task 2"       → Bỏ qua PM (phải có PM Brief sẵn)
"đã có spec, chạy Tech Lead"       → Bỏ qua PM + BA
"đã có task plan, chạy Dev luôn"   → Bỏ qua PM + BA + Tech Lead
```
