---
description: "Phase 7 — Maintenance, Bug Fixing & Iteration"
mode: agent
---

# Phase 7: Maintenance & Iteration

> **Agent tuỳ task:**
> - Bug Analysis: `@tech-lead` hoặc `@code-reviewer`
> - Bug Fix: `@backend-dev` hoặc `@frontend-dev`
> - Verify Fix: `@tester`
> - Documentation: `@tech-writer`

---

## 🐛 Bug Fixing Workflow

### Bước 1: Bug Analysis

Bug report: ${input:bug_description:Mô tả bug (steps to reproduce, expected vs actual behavior)}

Phân tích:
1. **Root Cause Analysis** — Tại sao bug xảy ra?
2. **Impact Assessment** — Ảnh hưởng gì? Urgent không?
3. **Fix Strategy** — Cách fix? Side effects?
4. **Prevention** — Làm sao tránh lặp lại?

### Bước 2: Fix Implementation (Dùng `@backend-dev` hoặc `@frontend-dev`)

- Fix đúng root cause, không quick-fix
- Thêm unit test cho case gây bug
- Không break existing functionality
- Comment giải thích fix

### Bước 3: Verify Fix (Dùng `@tester`)

- Fix có đúng root cause không?
- Tests có cover đủ scenarios không?
- Có regression risk không?

---

## 🔄 Feature Iteration Workflow

Khi cần thêm/improve feature:
1. **Phase 1** (PM) — Viết user stories cho feature mới
2. **Phase 2** (Architect) — Đánh giá impact lên architecture
3. **Phase 4** (Developer) — Code feature
4. **Phase 5** (QA) — Review + Test
5. **Phase 6** (DevOps) — Deploy

---

## ⚡ Performance Optimization

### Identify Bottlenecks (Dùng `@tech-lead`)
- Average/P99 response time
- Error rate, Database query time
- Top 3 bottlenecks + Root cause + Optimization strategy

### Implement Optimizations (Dùng `@backend-dev`)
- Benchmark before/after
- No regression, Proper caching invalidation
- Database indexes optimized

---

## 📝 Documentation Updates (Dùng `@tech-writer`)

Cập nhật:
1. README.md — Setup instructions
2. API docs — New/changed endpoints
3. Architecture docs — If structure changed
4. CHANGELOG.md — Version history

---

## 📅 Regular Maintenance Schedule

| Task | Frequency | Agent |
|------|-----------|-------|
| Dependency updates | Weekly | `@devops` |
| Security scan | Weekly | `@code-reviewer` |
| Performance review | Monthly | `@tech-lead` |
| Code quality audit | Monthly | `@code-reviewer` |
| Documentation review | Sprint end | `@tech-writer` |
| Tech debt assessment | Monthly | `@tech-lead` |

---

## ✅ Maintenance Checklist (Monthly)
- [ ] Dependencies updated (no known CVEs)
- [ ] Performance within SLA
- [ ] Error rate < threshold
- [ ] Monitoring alerts reviewed
- [ ] Tech debt tracked and prioritized
- [ ] Documentation up to date
- [ ] Backups verified
