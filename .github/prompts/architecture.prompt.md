---
description: "Phase 2 — Architecture Design (Solution Architect Agent)"
mode: agent
---

# Phase 2: Architecture Design

> **Agent khuyến nghị:** Architect (`@architect`)
> Chuyển sang agent **🏗️ Architect** trong dropdown trước khi chạy workflow này.

**Prerequisite:** Đã hoàn thành Phase 1 — có `docs/PRD.md`

---

## Bước 1: System Architecture Design

Đọc file `docs/PRD.md` và thiết kế System Architecture, lưu vào `docs/architecture.md`:

### 1. Architecture Style
- Chọn: Monolith / Microservices / Modular Monolith
- Giải thích lý do chọn, Trade-offs so với alternatives

### 2. Tech Stack Recommendation
| Layer | Technology | Lý do chọn | Alternatives |
|-------|-----------|-------------|--------------|
| Frontend | ? | ? | ? |
| Backend | ? | ? | ? |
| Database | ? | ? | ? |
| Cache | ? | ? | ? |
| Message Queue | ? | ? | ? |

### 3. System Component Diagram (Mermaid)
- Vẽ tất cả components và interactions

### 4. Data Flow Diagram
- Request flow từ client → server → database → response

### 5. Deployment Architecture
- Cloud services, Network topology, CDN, Load Balancer, Auto-scaling

---

## Bước 2: Database Design

Thiết kế Database Schema, lưu vào `docs/database-design.md`:

### 1. ERD (Mermaid erDiagram format)
### 2. Table Definitions
- Mỗi table: Columns (name, type, constraints), Indexes, Foreign keys
### 3. Migration Strategy — Versioning, seed data
### 4. Data Access Patterns — Queries thường xuyên, index optimization

---

## Bước 3: API Design

Thiết kế RESTful API, lưu vào `docs/api-specs/`:

### 1. API Conventions
- Base URL, Versioning, Auth method (JWT), Error format, Pagination

### 2. Endpoint Specifications
Cho mỗi endpoint:
```
### [METHOD] /api/v1/resource
- **Description:** ...
- **Auth Required:** Yes/No
- **Request Body:** (JSON schema)
- **Response 200:** (JSON schema)
- **Response 4xx/5xx:** (error format)
```

### 3. API Security — Rate limiting, Input validation, CORS

---

## Bước 4: Architecture Decision Records (ADR)

Tạo ADR cho mỗi quyết định quan trọng, lưu vào `docs/adr/`:

```
### ADR-001: [Tên quyết định]
- **Status:** Accepted
- **Context:** Vấn đề cần giải quyết
- **Decision:** Quyết định đã chọn
- **Consequences:** ✅ Pros / ❌ Cons
- **Alternatives Considered:** Các phương án khác
```

---

## ✅ Checklist Phase 2
- [ ] `docs/architecture.md` — System architecture đầy đủ
- [ ] `docs/database-design.md` — ERD + table definitions
- [ ] `docs/api-specs/` — API documentation
- [ ] `docs/adr/` — Architecture Decision Records
- [ ] Tech stack đã được CTO approve
- [ ] Security architecture đã được review
