---
description: "Phase 1 — Planning & Requirements Analysis (BA + PM Agents)"
mode: agent
---

# Phase 1: Planning & Requirements Analysis

> **Bước 1-2:** Dùng agent **🔎 BA** (Business Analyst) → Phân tích yêu cầu, tạo PRD, User Stories
> **Bước 3-4:** Dùng agent **📋 PM** (Project Manager) → Sprint Planning, Risk Assessment

---

## Bước 1: Tạo PRD (Product Requirements Document)

Dự án cần xây dựng: ${input:project_description:Mô tả ngắn gọn ý tưởng dự án}

Hãy tạo PRD đầy đủ và lưu vào `docs/PRD.md`, bao gồm:

### 1. Executive Summary
- Tên dự án, Mục tiêu kinh doanh, Target users
- Phạm vi dự án (In-scope / Out-of-scope)

### 2. Functional Requirements
- Liệt kê tất cả chức năng chính (FR-001, FR-002...)
- Mỗi requirement: ID, Tên, Mô tả, Priority (Must/Should/Could/Won't)

### 3. Non-Functional Requirements
- Performance (response time, throughput)
- Security (authentication, data protection)
- Scalability, Availability/Uptime

### 4. User Personas
- Ít nhất 2-3 personas với tên, vai trò, mục tiêu, pain points

### 5. Success Metrics
- KPIs đo lường thành công của dự án

---

## Bước 2: Tạo User Stories & Backlog

Dựa trên PRD vừa tạo, hãy tạo Product Backlog và lưu vào `docs/backlog.md`:

### Format cho mỗi User Story:
```
### Epic X: [Tên Epic]
#### User Story X.Y (US-XXX)
- **As a** [role]
- **I want** [feature]
- **So that** [benefit]
- **Priority:** [Must/Should/Could]
- **Story Points:** [1/2/3/5/8/13]
- **Acceptance Criteria:**
  - Given [context], When [action], Then [result]
```

Tạo ít nhất **15-20 user stories**, sắp xếp theo priority.

---

## Bước 3: Sprint Planning

Dựa trên backlog, hãy lập Sprint Plan và lưu vào `docs/sprint-plan.md`:
- Mỗi sprint: **2 tuần**
- Team velocity: **30 story points/sprint**
- Chia **4-6 sprints**

### Format:
```
### Sprint X: [Theme/Goal]
- **Duration:** [ngày bắt đầu] - [ngày kết thúc]
- **Sprint Goal:** [mục tiêu sprint]
- **Stories:** [danh sách story IDs + tổng points]
- **Risks:** [rủi ro tiềm ẩn]
- **Dependencies:** [phụ thuộc]
```

---

## Bước 4: Risk Assessment

Tạo Risk Matrix và lưu vào `docs/risk-assessment.md`:

| Risk ID | Category | Mô tả | Probability (1-5) | Impact (1-5) | Risk Score | Mitigation Strategy |
|---------|----------|--------|--------------------|--------------|------------|---------------------|

Phân loại: Technical, Resource, Schedule, External risks.
Ít nhất 10-15 risks, sắp xếp theo Risk Score giảm dần.

---

## ✅ Checklist Phase 1
- [ ] `docs/PRD.md` đã được tạo và review
- [ ] `docs/backlog.md` với ít nhất 15 user stories
- [ ] `docs/sprint-plan.md` với 4-6 sprints
- [ ] `docs/risk-assessment.md`
- [ ] CTO (bạn) đã review và approve tất cả documents
