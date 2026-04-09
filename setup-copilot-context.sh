#!/bin/bash
# =============================================================================
# SCRIPT: Ghép hệ thống Context Persistence + GitHub Copilot vào dự án có sẵn
# USAGE:  bash setup-copilot-context.sh [đường-dẫn-đến-thư-mục-gốc-dự-án]
# EXAMPLE: bash setup-copilot-context.sh /home/user/my-project
# =============================================================================

set -e

# ── Màu sắc hiển thị ──────────────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; CYAN='\033[0;36m'; NC='\033[0m'
ok()   { echo -e "${GREEN}  ✅ $1${NC}"; }
info() { echo -e "${CYAN}  ℹ️  $1${NC}"; }
warn() { echo -e "${YELLOW}  ⚠️  $1${NC}"; }
step() { echo -e "\n${BLUE}▶ $1${NC}"; }

# ── Đường dẫn ─────────────────────────────────────────────────────────────────
ROOT="${1:-$(pwd)}"
PROJECT_NAME=$(basename "$ROOT")
DATE=$(date '+%Y-%m-%d')
NOW=$(date '+%Y-%m-%dT%H:%M:%S%z')

# Phát hiện cấu trúc dự án
BACKEND_DIR=""
FRONTEND_DIR=""

for candidate in backend Backend be server api; do
  [ -d "$ROOT/$candidate" ] && BACKEND_DIR="$candidate" && break
done

for candidate in frontend Frontend fe client web ui; do
  [ -d "$ROOT/$candidate" ] && FRONTEND_DIR="$candidate" && break
done

echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║         COPILOT CONTEXT SETUP — Dự án: $PROJECT_NAME         ${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""
info "Root: $ROOT"
info "Backend folder: ${BACKEND_DIR:-'(không tìm thấy)'}"
info "Frontend folder: ${FRONTEND_DIR:-'(không tìm thấy)'}"

# ── Bước 1: Tạo cấu trúc thư mục ─────────────────────────────────────────────
step "Bước 1: Tạo thư mục"
mkdir -p "$ROOT/.github/instructions"
mkdir -p "$ROOT/.agents/context/archive"
mkdir -p "$ROOT/.agents/workflows"
mkdir -p "$ROOT/.vscode"
ok "Đã tạo thư mục .github, .agents, .vscode"

# ── Bước 2: ACTIVE_CONTEXT.md ─────────────────────────────────────────────────
step "Bước 2: Tạo ACTIVE_CONTEXT.md"
cat > "$ROOT/.agents/context/ACTIVE_CONTEXT.md" << CONTEXT_EOF
# ACTIVE CONTEXT — $PROJECT_NAME
Last Updated: $NOW
Status: INIT

## 🎯 TASK HIỆN TẠI
> (Điền task đang làm vào đây)

## ✅ ĐÃ HOÀN THÀNH
- [Init] Setup hệ thống context persistence + Copilot integration

## 🔄 ĐANG LÀM
- Bước: WAITING
- Mô tả: Chờ task mới từ user
- Trạng thái: ✅ READY

## ⏭️ BƯỚC TIẾP THEO
> Chờ USER giao task mới.

## 📁 FILES ĐÃ THAY ĐỔI
| File | Thay đổi | Trạng thái |
|------|----------|------------|
| .github/copilot-instructions.md | Tạo mới | ✅ Done |
| .agents/context/ACTIVE_CONTEXT.md | Tạo mới | ✅ Done |

## ⚠️ VẤN ĐỀ / CẦN CHÚ Ý
> (Ghi chú vấn đề kỹ thuật quan trọng ở đây)

## 🧠 CONTEXT KỸ THUẬT
- Project root: $ROOT
- Backend: ${BACKEND_DIR:-(chưa xác định)}
- Frontend: ${FRONTEND_DIR:-(chưa xác định)}
- Ngày setup: $DATE

## 🔗 LIÊN KẾT QUAN TRỌNG
- Branch hiện tại: \$(git -C "$ROOT" branch --show-current 2>/dev/null || echo 'unknown')

---
> **📌 GHI CHÚ CHO AI:** Đọc file này ĐẦU TIÊN trước khi làm bất cứ điều gì.
> Sau mỗi bước: cập nhật ĐÃ HOÀN THÀNH ✅, ĐANG LÀM 🔄, BƯỚC TIẾP THEO ⏭️, FILES 📁
CONTEXT_EOF
ok "Đã tạo .agents/context/ACTIVE_CONTEXT.md"

# ── Bước 3: copilot-instructions.md (Global) ───────────────────────────────────
step "Bước 3: Tạo .github/copilot-instructions.md"
cat > "$ROOT/.github/copilot-instructions.md" << COPILOT_EOF
# GitHub Copilot Instructions — $PROJECT_NAME

---

## 🧠 CONTEXT PERSISTENCE — ƯU TIÊN CAO NHẤT

> ⚠️ **BẮT BUỘC:** Đọc file \`.agents/context/ACTIVE_CONTEXT.md\` NGAY KHI bắt đầu session.
> File này chứa: task đang làm, tiến độ, files đã thay đổi, bước tiếp theo.

### Quy trình EVERY session:
1. **MỞ SESSION** → Đọc \`.agents/context/ACTIVE_CONTEXT.md\` → Tóm tắt cho user
2. **SAU MỖI BƯỚC** → Cập nhật: ✅ ĐÃ HOÀN THÀNH | 🔄 ĐANG LÀM | ⏭️ BƯỚC TIẾP THEO | 📁 FILES
3. **TASK XONG** → Archive: \`mv .agents/context/ACTIVE_CONTEXT.md .agents/context/archive/COMPLETED_${DATE}_[task].md\`

### Cập nhật nhanh sau mỗi bước:
\`\`\`
✅ ĐÃ HOÀN THÀNH: - [Bước X]: [mô tả] — File: path/to/file
🔄 ĐANG LÀM: Bước X+1 | [đang làm gì] | IN_PROGRESS
⏭️ BƯỚC TIẾP THEO: 1. [bước kế tiếp]
\`\`\`

---

## 🏗️ CẤU TRÚC DỰ ÁN

- **Root:** \`$ROOT\`
- **Backend:** \`${BACKEND_DIR:-(cấu hình bên dưới)}\`
- **Frontend:** \`${FRONTEND_DIR:-(cấu hình bên dưới)}\`

---

## 📐 CODING STANDARDS

### General (áp dụng tất cả):
- Clean code: hàm < 20 dòng, tên biến có ý nghĩa, single responsibility
- Không hardcode credentials/URLs — dùng env variables
- Xử lý error đầy đủ, không nuốt exceptions
- Input validation ở entry points (controller/API handler level)
- Log: INFO=business events, WARN=recoverable, ERROR=failures

### Git Conventions:
- Commit format: \`type(scope): description\` (feat, fix, docs, refactor, test, chore)
- Branch: \`feature/\`, \`bugfix/\`, \`hotfix/\`

### API Response (chuẩn hóa):
\`\`\`json
{ "success": true, "data": {}, "error": null, "message": "OK" }
\`\`\`

---

## 💬 TRIGGER PHRASES

| User nói | AI làm |
|----------|--------|
| "tiếp tục" / "continue" / "làm tiếp" | Đọc ACTIVE_CONTEXT → tóm tắt |
| "hôm qua làm gì rồi" | Đọc ACTIVE_CONTEXT → báo cáo tiến độ |
| "bắt đầu task: [X]" | Update ACTIVE_CONTEXT với task mới |
| "xong rồi" / "done" | Archive context, tạo ACTIVE_CONTEXT mới |
COPILOT_EOF
ok "Đã tạo .github/copilot-instructions.md"

# ── Bước 4: Path-specific instructions ────────────────────────────────────────
step "Bước 4: Tạo instruction files theo loại file"

# Backend (Java/Spring Boot)
cat > "$ROOT/.github/instructions/backend.instructions.md" << 'BACK_EOF'
---
applyTo: "**/*.java"
---
# Backend Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md`

## Patterns
- Architecture: `Controller → Service (interface) → ServiceImpl → Repository`
- Response: dùng `ResponseEntity<ApiResponse<T>>` wrapper
- Exception: throw custom exceptions, handled by `@ControllerAdvice`
- Security: `@PreAuthorize` trên mọi endpoint cần auth
- Logging: `@Slf4j`, không dùng `System.out.println`
- Validation: `@Valid` trên @RequestBody, dùng annotation constraints
BACK_EOF
ok "Đã tạo backend.instructions.md (*.java)"

# Frontend (React/TypeScript)
cat > "$ROOT/.github/instructions/frontend.instructions.md" << 'FRONT_EOF'
---
applyTo: "**/*.{ts,tsx}"
---
# Frontend Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md`

## Patterns
- Component: PascalCase, `React.FC<Props>` với interface riêng
- Custom hooks: prefix `use` (e.g. `useData`, `useSubmission`)
- API: Axios instance riêng với interceptors, không dùng `fetch` trực tiếp
- State: React Query cho server state, Context/Zustand cho client state
- Error: Error Boundary + toast notification cho user
- Types: strict TypeScript, không dùng `any`
FRONT_EOF
ok "Đã tạo frontend.instructions.md (*.ts, *.tsx)"

# Python (nếu có)
cat > "$ROOT/.github/instructions/python.instructions.md" << 'PY_EOF'
---
applyTo: "**/*.py"
---
# Python Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md`

## Patterns
- Framework: FastAPI với Pydantic models cho request/response
- Response: `{"success": true, "data": ..., "error": null}`
- Exception: raise HTTPException với status code rõ ràng
- Type hints: bắt buộc với mọi function signature
- Logging: dùng `logging` module, không dùng `print`
PY_EOF
ok "Đã tạo python.instructions.md (*.py)"

# ── Bước 5: VS Code settings ──────────────────────────────────────────────────
step "Bước 5: Cấu hình VS Code settings"

# Kiểm tra file settings có tồn tại không
if [ -f "$ROOT/.vscode/settings.json" ]; then
  warn "settings.json đã tồn tại — KHÔNG ghi đè! Thêm thủ công phần Copilot."
  cat >> "$ROOT/.vscode/settings.json.copilot-addon" << SETTINGS_EOF
// ── Thêm vào .vscode/settings.json của bạn ──
"github.copilot.chat.codeGeneration.instructions": [
  { "text": "CRITICAL: Always read .agents/context/ACTIVE_CONTEXT.md first. Update it after each completed step." },
  { "file": ".agents/context/ACTIVE_CONTEXT.md" }
],
"github.copilot.chat.testGeneration.instructions": [
  { "text": "Read .agents/context/ACTIVE_CONTEXT.md to understand current module being tested." }
],
"chat.instructionsFilesLocations": { ".github/instructions": true }
SETTINGS_EOF
  warn "→ Nội dung cần thêm đã lưu vào: .vscode/settings.json.copilot-addon"
else
  cat > "$ROOT/.vscode/settings.json" << SETTINGS_EOF
{
  "github.copilot.chat.codeGeneration.instructions": [
    {
      "text": "CRITICAL: Always read .agents/context/ACTIVE_CONTEXT.md first. Update it after each completed step with what was done, current step, and next steps."
    },
    {
      "file": ".agents/context/ACTIVE_CONTEXT.md"
    }
  ],
  "github.copilot.chat.testGeneration.instructions": [
    {
      "text": "Read .agents/context/ACTIVE_CONTEXT.md to understand which module and feature is being tested."
    }
  ],
  "github.copilot.chat.commitMessageGeneration.instructions": [
    {
      "text": "Format: type(scope): description. Types: feat, fix, docs, refactor, test, chore."
    }
  ],
  "chat.instructionsFilesLocations": {
    ".github/instructions": true
  }
}
SETTINGS_EOF
  ok "Đã tạo .vscode/settings.json"
fi

# ── Bước 6: .gitignore ────────────────────────────────────────────────────────
step "Bước 6: Cập nhật .gitignore"
GITIGNORE="$ROOT/.gitignore"
IGNORE_ENTRY="# Context persistence (không commit archive cũ)"
if [ -f "$GITIGNORE" ] && grep -q ".agents/context/archive" "$GITIGNORE" 2>/dev/null; then
  warn ".gitignore đã có entry cho .agents/context/archive"
else
  echo "" >> "$GITIGNORE"
  echo "$IGNORE_ENTRY" >> "$GITIGNORE"
  echo ".agents/context/archive/*.md" >> "$GITIGNORE"
  echo "*.copilot-addon" >> "$GITIGNORE"
  ok "Đã thêm .agents/context/archive vào .gitignore"
fi

# ── Tóm tắt ───────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                    🎉 SETUP HOÀN TẤT!                       ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "  📁 Cấu trúc đã tạo trong: ${CYAN}$ROOT${NC}"
echo ""
echo "  .github/"
echo "  ├── copilot-instructions.md    ← Copilot đọc tự động"
echo "  └── instructions/"
echo "      ├── backend.instructions.md"
echo "      ├── frontend.instructions.md"
echo "      └── python.instructions.md"
echo "  .agents/context/"
echo "  ├── ACTIVE_CONTEXT.md          ← 🧠 Bộ nhớ của AI"
echo "  └── archive/"
echo "  .vscode/"
echo "  └── settings.json              ← Copilot config"
echo ""
echo -e "${YELLOW}  ⚠️  BƯỚC TIẾP THEO (thủ công):${NC}"
echo "  1. Mở VS Code tại: $ROOT  (PHẢI mở từ root chứa .github)"
echo "  2. Điền thông tin dự án vào: .github/copilot-instructions.md"
echo "  3. Điền thông tin vào: .agents/context/ACTIVE_CONTEXT.md"
echo "  4. Khi dùng Copilot Chat: nói 'Đọc ACTIVE_CONTEXT và tiếp tục'"
echo ""
