# Project Custom Instructions for GitHub Copilot

---

## 🧠 CONTEXT PERSISTENCE — ƯU TIÊN CAO NHẤT

> ⚠️ **BẮT BUỘC:** Trước khi làm BẤT KỲ điều gì, hãy đọc file:
> **`.agents/context/ACTIVE_CONTEXT.md`**
>
> File này chứa: task đang làm, tiến độ hiện tại, files đã thay đổi, và bước tiếp theo.
> Nếu không đọc file này trước, bạn sẽ không hiểu context và làm sai.

### Quy trình bắt buộc trong EVERY session:
1. **MỞ SESSION** → Đọc `.agents/context/ACTIVE_CONTEXT.md` ngay lập tức → Tóm tắt cho user
2. **SAU MỖI BƯỚC HOÀN THÀNH** → Cập nhật section `✅ ĐÃ HOÀN THÀNH` + `🔄 ĐANG LÀM` + `⏭️ BƯỚC TIẾP THEO`
3. **TASK XONG** → Rename file thành `archive/COMPLETED_[date]_[task].md`, tạo file mới

### Format cập nhật ACTIVE_CONTEXT.md sau mỗi bước:
```
## ✅ ĐÃ HOÀN THÀNH
- [Bước X]: [mô tả ngắn] — File: `path/to/file.java`

## 🔄 ĐANG LÀM
- Bước: X+1 | Mô tả: [đang làm gì] | Trạng thái: IN_PROGRESS

## ⏭️ BƯỚC TIẾP THEO
1. [bước kế tiếp cần làm]
```

---



> Đây là instructions tự động được inject vào MỌI cuộc hội thoại Copilot Chat trong workspace này.

## 🏢 Team Structure

Dự án này sử dụng hệ thống AI Agent Team với 9 vai trò chuyên biệt.
Chi tiết team registry: `.agents/team/TEAM.md`

## 📐 Development Workflow (7 Phases)

1. **Planning** (`/planning`) — PM/BA tạo PRD, Backlog, Sprint Plan
2. **Architecture** (`/architecture`) — Architect thiết kế system, DB, API
3. **Setup** (`/setup`) — Scaffolding project structure
4. **Development** (`/development`) — Backend/Frontend implementation
5. **Code Review** (`/code-review`) — Review + Testing
6. **Deployment** (`/deployment`) — Docker, CI/CD, Deploy
7. **Maintenance** (`/maintenance`) — Bug fixes, iterations

## 🎯 Coding Standards (Áp dụng cho mọi code)

### General
- Viết clean code: hàm < 20 dòng, tên biến có ý nghĩa, single responsibility
- Tuân thủ SOLID principles
- Không dùng magic numbers/strings — dùng constants/enums
- Xử lý error đầy đủ — không nuốt exceptions
- Input validation ở controller level
- Logging: INFO cho business events, WARN cho recoverable errors, ERROR cho failures

### Security
- Parameterized queries (chống SQL injection)
- Input sanitization (chống XSS)
- Không hardcode secrets trong code
- Luôn check authorization trước khi trả data

### Documentation
- JSDoc/Javadoc cho public methods
- Comment khi logic phức tạp, không comment khi code self-explanatory
- API responses format nhất quán: `{ success, data, error, meta }`

### Git Conventions
- Commit message format: `type(scope): description`
- Types: feat, fix, docs, style, refactor, test, chore
- Branch naming: `feature/`, `bugfix/`, `hotfix/`, `release/`

## 📄 Project Documents Location
- PRD: `docs/PRD.md`
- Backlog: `docs/backlog.md`
- Sprint Plan: `docs/sprint-plan.md`
- Architecture: `docs/architecture.md`
- Database Design: `docs/database-design.md`
- API Specs: `docs/api-specs/`
- ADR: `docs/adr/`
