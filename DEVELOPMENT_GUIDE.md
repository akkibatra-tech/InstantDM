# InstantDM — Developer & Operator Guide

Welcome to **InstantDM**, a production-grade Instagram DM Automation SaaS platform designed for creators, brands, and agencies using official Meta APIs.

---

## 1. Quickstart — Running with Docker Compose

Ensure Docker and Docker Desktop are running, then execute:

```bash
# 1. Boot up all 7 production containers
docker compose up -d

# 2. Check service container health status
docker compose ps

# 3. View live server logs
docker compose logs -f backend
```

Once running:
- **FastAPI REST API Base URL:** `http://localhost:8000/api/v1`
- **Interactive OpenAPI Docs (Swagger UI):** `http://localhost:8000/docs`
- **Nginx Reverse Proxy Gateway:** `http://localhost:80`
- **RabbitMQ Management Dashboard:** `http://localhost:15672` (Login: `admin` / `rabbitmq_secure_password_2026`)
- **MinIO Object Console:** `http://localhost:9001` (Login: `minio_admin` / `minio_secure_password_2026`)
- **Meilisearch Health Check:** `http://localhost:7700/health`

---

## 2. Platform Architecture Overview

InstantDM is structured as a low-cost, high-throughput **Modular Monolith**:

```
d:\Projects\InstantDM\
├── backend/                        # FastAPI Async Backend App
│   ├── app/
│   │   ├── api/v1/                 # REST API Routers
│   │   │   ├── admin.py            # Platform Admin & Global Feature Flags
│   │   │   ├── ai_agent.py         # Optional Gemini AI Assistant & Prompts
│   │   │   ├── analytics.py        # Overview KPIs, Top Keywords & Growth Charts
│   │   │   ├── auth.py             # User Reg/Login, JWT Access & Refresh Tokens
│   │   │   ├── automations.py      # Rule Engine (Comments, Stories, Keywords)
│   │   │   ├── billing.py          # Plan Quotas, Coupons, Referral Links
│   │   │   ├── contacts.py         # Lead Management & Instant CSV Export Stream
│   │   │   ├── inbox.py            # Reply Desk Conversations & Messages
│   │   │   ├── meta.py             # Meta OAuth & SHA256 Webhook Ingestion
│   │   │   └── websocket.py        # Real-time WebSocket Live Chat Server
│   │   ├── core/                   # Security, Hashing & Environment Config
│   │   │   └── security.py
│   │   ├── engine/                 # Rule Evaluator & Sliding-Window Rate Limiter
│   │   │   ├── rate_limiter.py
│   │   │   └── rule_evaluator.py
│   │   ├── integrations/meta/      # Meta Graph API v19.0 Client
│   │   │   └── client.py
│   │   ├── modules/ai_agent/       # Decoupled AI Gateway & Hinglish Classifier
│   │   │   └── ai_gateway.py
│   │   └── main.py                 # FastAPI Application Entrypoint
│   ├── tests/                      # Pytest Test Suites
│   │   ├── test_auth_api.py
│   │   ├── test_rule_evaluator.py
│   │   └── test_webhook_api.py
│   ├── Dockerfile                  # Optimized Python 3.11 Container
│   └── requirements.txt            # Clean Dependencies
│
├── frontend/                       # Cross-Platform Flutter Application
│   ├── lib/
│   │   ├── core/                   # Shared Design System, Router, Network & DI
│   │   └── features/               # Feature Modules (Auth, Dashboard, Inbox, etc.)
│   ├── test/                       # Flutter Widget Tests
│   └── pubspec.yaml                # Flutter Dependencies
│
├── nginx/                          # Nginx Gateway Configuration
│   └── nginx.conf
│
├── .github/workflows/              # Automated CI/CD & Deployment Pipeline
│   └── ci_cd.yml
│
└── docker-compose.yml              # Production Multi-Container Orchestrator
```

---

## 3. Running Automated Tests

### Backend Pytest Suite:
```bash
cd backend
pytest -v
```

### Frontend Flutter Test Suite:
```bash
cd frontend
flutter test
```

---

## 4. Environment Variables Reference (`.env`)

```env
# PostgreSQL Database
POSTGRES_DB=instantdm
POSTGRES_USER=instantdm_user
POSTGRES_PASSWORD=instantdm_secure_password_2026

# Redis
REDIS_PASSWORD=redis_secure_password_2026

# RabbitMQ Broker
RABBITMQ_DEFAULT_USER=admin
RABBITMQ_DEFAULT_PASS=rabbitmq_secure_password_2026

# Meta Integration
META_APP_ID=your_meta_app_id
META_APP_SECRET=your_meta_app_secret
META_WEBHOOK_VERIFY_TOKEN=instantdm_verify_token_2026

# Security & AI
SECRET_KEY=instantdm_jwt_secret_key_super_secure_32bytes_min!
GEMINI_API_KEY=your_gemini_api_key
```
