---
description: "Phase 6 — Deployment & DevOps (DevOps Agent)"
mode: agent
---

# Phase 6: Deployment & DevOps

> **Agent khuyến nghị:** DevOps (`@devops`)
> Chuyển sang agent **🔧 DevOps** trong dropdown.

**Prerequisite:** Đã hoàn thành Phase 5 — code đã review & test xong

---

## Bước 1: Dockerize Application

Tech stack: ${input:tech_stack:Tech stack của project (vd: Node.js + PostgreSQL + React)}

Tạo Docker setup:
1. **Multi-stage Dockerfile** (build + production) — minimize image size
2. **Non-root user**, Health check endpoint
3. **Docker Compose** cho local dev (app + db + redis + ...)
4. **.dockerignore** file
5. **Environment variables** qua .env file

---

## Bước 2: CI/CD Pipeline

Tạo CI/CD pipeline hoàn chỉnh (GitHub Actions):

### On Pull Request:
- Lint check, Type check, Unit tests, Integration tests
- Build check, Security scan (npm audit / OWASP)
- Comment test coverage on PR

### On Merge to develop:
- All above + Build Docker image + Push to Registry
- Deploy to Staging + Smoke tests
- Notify team (Slack/Discord)

### On Merge to main (Release):
- All above + Tag version (semantic versioning)
- Deploy to Production (manual approval)
- Create GitHub Release + Notify team

### Scheduled:
- Nightly security scans, Dependency update checks

---

## Bước 3: Infrastructure as Code

Cloud Provider: ${input:cloud_provider:Cloud provider (AWS/GCP/Azure/Self-hosted)}

Tạo IaC (Terraform/Pulumi) cho:
1. Container orchestration (ECS/GKE/AKS hoặc VM)
2. Managed Database, Redis
3. Load Balancer, SSL Certificate, DNS
4. Storage (S3/GCS) nếu cần
5. VPC + Security Groups

---

## Bước 4: Monitoring & Observability

Setup monitoring stack:

### Logging
- Structured logging format
- Log aggregation (CloudWatch / ELK / Loki)
- Log retention policy

### Metrics & Dashboard
- Application: response time, error rate, throughput
- Infrastructure: CPU, memory, disk
- Business: active users, transactions

### Alerting
- Error rate > 5% → Alert
- Response time > 2s → Warning
- CPU > 80% → Warning
- Health check failure → Critical

---

## Bước 5: Production Readiness Checklist

Review:
1. [ ] SSL/TLS configured
2. [ ] CORS properly configured
3. [ ] Rate limiting enabled
4. [ ] Health check endpoints working
5. [ ] Graceful shutdown implemented
6. [ ] Database migrations automated
7. [ ] Backup strategy configured
8. [ ] Rollback procedure documented
9. [ ] Environment variables secured
10. [ ] Monitoring & alerts active
11. [ ] Load testing completed

---

## ✅ Checklist Phase 6
- [ ] Docker setup working
- [ ] CI/CD pipeline active
- [ ] Staging environment running
- [ ] Production environment ready
- [ ] Monitoring dashboard configured
- [ ] Alert rules active
- [ ] Runbook documented
