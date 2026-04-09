---
description: "Phase 5 — Code Review & Testing (QA Agents)"
mode: agent
---

# Phase 5: Code Review & Testing

> **Agent khuyến nghị:**
> - Code Review: `@code-reviewer`
> - Test Writing: `@tester`
> ⚠️ Đây là phase QUAN TRỌNG NHẤT. Code không qua review = code không đủ chất lượng.

**Prerequisite:** Đã hoàn thành Phase 4 — feature đã code xong

---

## Bước 1: Code Review (Dùng agent `@code-reviewer`)

Feature cần review: ${input:feature_name:Tên feature hoặc mô tả code cần review}

### Review theo 6 tiêu chí:

1. 🔒 **Security** — SQL Injection, XSS, CSRF, Auth bypass, Sensitive data exposure, Input sanitization
2. ⚡ **Performance** — N+1 queries, Memory leaks, Unnecessary computations, Caching, Index usage
3. 🏗️ **Architecture Compliance** — Tuân thủ patterns, Separation of concerns, Dependency direction
4. 📝 **Code Quality** — SOLID, DRY, Clean code, Naming conventions
5. 🛡️ **Error Handling** — Edge cases, Graceful degradation, Error messages, Logging
6. 🧪 **Testability** — Dễ test, Dependencies injectable, Pure functions

### Output Format BẮT BUỘC:
```
🔴 CRITICAL (must fix): [issue + suggested fix]
🟡 WARNING (should fix): [issue + suggested fix]
🟢 SUGGESTION (nice to have): [improvement]
✅ GOOD PRACTICES: [what's done well]
📊 Overall Score: ?/10
```

**Sau khi nhận review:** Fix 🔴 CRITICAL → fix 🟡 WARNING → re-review.

---

## Bước 2: Viết Tests (Dùng agent `@tester`)

### 2.1 Unit Tests
- Test mọi public method
- Happy path + Error cases + Edge cases
- Null/undefined, Empty, Boundary values, Invalid types
- Mock external dependencies
- Target coverage >= 80%

### 2.2 Integration Tests
- Test mỗi endpoint: happy path + error cases
- Test authentication/authorization
- Test request validation, DB operations
- Test response format consistency
- Setup/Teardown test data properly

### 2.3 E2E Tests (nếu cần)
- Test user flows hoàn chỉnh
- Framework: Cypress / Playwright

---

## Bước 3: Security Audit (Dùng agent `@code-reviewer`)

Thực hiện security audit theo OWASP Top 10:
- A01: Broken Access Control
- A02: Cryptographic Failures
- A03: Injection
- A04: Insecure Design
- A05: Security Misconfiguration
- A06: Vulnerable Components
- A07: Auth Failures
- A08: Data Integrity Failures
- A09: Logging Failures
- A10: SSRF

Kiểm tra cả dependencies (package.json / pom.xml) cho known CVEs.

---

## Bước 4: Performance Review (Optional)

Phân tích performance:
1. Database queries — N+1 problems?
2. Memory usage — leak risks?
3. API response time — bottlenecks?
4. Frontend rendering — unnecessary re-renders?
5. Bundle size analysis
6. Caching strategy đã tối ưu chưa?

---

## ✅ Checklist Phase 5
### Code Review
- [ ] Code review score >= 7/10
- [ ] Tất cả 🔴 CRITICAL đã fix
- [ ] Hầu hết 🟡 WARNING đã fix
- [ ] Re-review passed

### Testing
- [ ] Unit tests (coverage >= 80%)
- [ ] Integration tests done
- [ ] Tất cả tests pass

### Security
- [ ] Security audit completed
- [ ] Không có CRITICAL vulnerabilities
- [ ] Dependencies không có known CVEs

### Final
- [ ] Code merge-ready → Chuyển Phase 6
