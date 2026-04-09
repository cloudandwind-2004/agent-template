---
description: "Phase 4 — Feature Development (Backend & Frontend Dev Agents)"
mode: agent
---

# Phase 4: Feature Development

> **Agent khuyến nghị:** Backend Dev (`@backend-dev`) + Frontend Dev (`@frontend-dev`)
> **Nguyên tắc:** Mỗi lần chỉ code 1 feature, review xong mới làm feature tiếp.

**Prerequisite:** Đã hoàn thành Phase 3 — project đã scaffold xong

---

## Bước 1: Tạo Implementation Plan

Feature cần implement: ${input:feature_name:Tên feature hoặc User Story ID (vd: US-001)}

Đọc các docs tham khảo:
- User Story: `docs/backlog.md`
- Architecture: `docs/architecture.md`
- Database Schema: `docs/database-design.md`
- API Spec: `docs/api-specs/`

Tạo implementation plan bao gồm:
1. **Files cần tạo/sửa** — danh sách đầy đủ
2. **Thứ tự implement** — theo dependency chain
3. **Mô tả mỗi file** — sẽ code gì
4. **Estimated complexity** — Low/Medium/High
5. **Potential challenges/risks**

> ⚠️ **USER (CTO) sẽ review plan trước khi bắt đầu code!**

---

## Bước 2: Implement Backend (Dùng agent `@backend-dev`)

Implement theo plan đã tạo, theo thứ tự:
1. **Model/Entity** — Schema definition
2. **Repository/DAO** — Data access layer
3. **Service** — Business logic
4. **Controller** — API endpoints
5. **Validation** — Input validation middleware
6. **Unit Tests** — Test cho service layer

### Coding Standards:
- SOLID principles, Clean Code (functions < 20 lines)
- Error handling đầy đủ với custom exceptions
- Input validation, Logging, JSDoc/Javadoc
- Không hardcode → dùng constants/config
- API response format: `{ success, data, error, meta }`

---

## Bước 3: Implement Frontend (Dùng agent `@frontend-dev`)

Implement UI cho feature:
1. **Component structure** — Presentational vs Container
2. **Responsive** — Mobile-first
3. **States** — Loading skeletons, Error states, Empty states
4. **Form validation** — Client-side
5. **Accessibility** — ARIA labels, keyboard navigation
6. **Transitions/animations** — Smooth UX

---

## Bước 4: Self-review trước khi chuyển QA

Tự review code vừa viết:
1. Có missing edge cases không?
2. Error handling đã đầy đủ chưa?
3. Có security vulnerabilities không?
4. Performance concerns?
5. Có follow conventions của project không?

Nếu tìm thấy issues → fix luôn.

---

## ✅ Checklist Phase 4 (cho mỗi feature)
- [ ] Implementation plan đã được CTO review
- [ ] Backend code complete
- [ ] Frontend code complete (nếu có)
- [ ] Self-review passed
- [ ] Code compiles / builds thành công
- [ ] Basic manual testing passed
- [ ] Sẵn sàng chuyển Phase 5 (Code Review + Testing)
