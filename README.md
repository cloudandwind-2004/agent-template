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

## 🎯 Cách sử dụng với GitHub Copilot

### Bước 1: Chọn Agent từ Dropdown

Trong Copilot Chat → Click dropdown **"Agent ▾"** góc trên trái → Chọn agent phù hợp:

| Agent | Khi nào dùng |
|-------|-------------|
| 🧑‍💼 Tech Lead | Quyết định kỹ thuật, review architecture |
| 📋 PM/BA | Planning, PRD, User Stories |
| 🏗️ Architect | Thiết kế system, DB, API |
| 👨‍💻 Backend Dev | Code backend, API, services |
| 🎨 Frontend Dev | Code UI components, pages |
| 🔍 Code Reviewer | Review code, security audit |
| 🧪 Tester | Viết unit/integration tests |
| 🔧 DevOps | Docker, CI/CD, deployment |
| 📝 Tech Writer | Documentation, README, CHANGELOG |

### Bước 2: Gõ `/` để chạy Workflow

Gõ `/` trong chat input → chọn workflow:

| Lệnh | Phase | Mô tả |
|-------|-------|-------|
| `/planning` | Phase 1 | Tạo PRD, Backlog, Sprint Plan, Risk Assessment |
| `/architecture` | Phase 2 | Thiết kế System, Database, API |
| `/setup` | Phase 3 | Scaffolding project structure |
| `/development` | Phase 4 | Implement features (Backend + Frontend) |
| `/code-review` | Phase 5 | Code Review + Testing + Security Audit |
| `/deployment` | Phase 6 | Docker, CI/CD, Infrastructure |
| `/maintenance` | Phase 7 | Bug fixes, Performance, Iteration |

### Bước 3: Kết hợp Agent + Workflow

**Ví dụ bắt đầu dự án:**
1. Chọn agent **📋 PM/BA** → Gõ `/planning`
2. Chọn agent **🏗️ Architect** → Gõ `/architecture`
3. Chọn agent **👨‍💻 Backend Dev** → Gõ `/setup`
4. Chọn agent **👨‍💻 Backend Dev** → Gõ `/development`
5. Chọn agent **🔍 Code Reviewer** → Gõ `/code-review`
6. Chọn agent **🔧 DevOps** → Gõ `/deployment`

## ⚠️ Lưu ý quan trọng

1. **Reload VS Code** sau khi clone repo: `Ctrl+Shift+P` → `Developer: Reload Window`
2. **copilot-instructions.md** tự động inject vào MỌI cuộc chat — coding standards luôn được áp dụng
3. **Code Reviewer** cố ý KHÔNG có quyền edit code — chỉ đọc và review
4. **Bạn (USER) = CTO** — mọi quyết định cuối cùng đều do bạn phê duyệt
