---
description: "Phase 3 — Project Setup & Scaffolding"
mode: agent
---

# Phase 3: Project Setup & Scaffolding

> **Agent khuyến nghị:** Backend Dev hoặc DevOps
> Dùng agent **👨‍💻 Backend Dev** hoặc **🔧 DevOps** để scaffolding.

**Prerequisite:** Đã hoàn thành Phase 2 — có `docs/architecture.md`

---

## Bước 1: Khởi tạo Project

Đọc file `docs/architecture.md` và khởi tạo project:

1. **Project structure** theo architecture đã thiết kế
2. **Package.json / pom.xml** với tất cả dependencies
3. Chạy lệnh init framework (npx create-next-app, spring init, etc.)

---

## Bước 2: Cấu hình Development Environment

Setup development environment:
1. **Docker Compose** cho local dev (database, redis, etc.)
2. **Environment files** (.env.example, .env.local)
3. **Linting** — ESLint + Prettier hoặc checkstyle
4. **TypeScript config** (nếu dùng TS)
5. **Git hooks** (husky + lint-staged)
6. **.gitignore** + **EditorConfig**

---

## Bước 3: Base Code & Utilities

Tạo base code:
1. **Database connection** setup
2. **Logger** configuration
3. **Error handling** middleware/filter
4. **Response wrapper** (standardized API response format)
5. **Validation** utilities
6. **Constants / Enums**
7. **Base Repository / Base Service** patterns

---

## Bước 4: CI/CD Pipeline cơ bản

Tạo GitHub Actions workflow:
1. Lint + Format check on PR
2. Run tests on PR
3. Build check on PR
4. Auto-deploy to staging on merge to develop

---

## Bước 5: Verify Setup

Chạy verify project setup:
```bash
npm install && npm run build
# hoặc
mvn clean compile
```

---

## ✅ Checklist Phase 3
- [ ] Project khởi tạo thành công
- [ ] Docker compose chạy được
- [ ] Linting + formatting hoạt động
- [ ] Base utilities đã tạo
- [ ] CI pipeline đã setup
- [ ] `npm run dev` hoặc tương đương chạy thành công
- [ ] README.md có hướng dẫn setup cho developer mới
