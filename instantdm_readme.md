# InstantDM

**InstantDM** is a full-stack Instagram Direct Message (DM) automation, AI-powered conversational agent, and real-time audience engagement platform. Built with a **FastAPI (Python)** backend, a **Flutter** cross-platform frontend, and **Docker/Nginx** orchestration, it enables creators and businesses to automate Meta/Instagram DMs, manage leads, deploy AI agents, and run interactive live audience sessions.

---

## Key Features

### Backend & Automation Engine (`backend/`)
- **Meta & Instagram Graph API Integration:** Native OAuth and webhook handling (`api/v1/meta.py`, `integrations/meta/client.py`) for receiving and responding to Instagram DMs and comments in real time.
- **Rule-Based Automation & Rate Limiting:** Configurable rule evaluation engine (`engine/rule_evaluator.py`) paired with built-in rate limiting (`engine/rate_limiter.py`) to comply with Meta API limits.
- **AI Agent Gateway:** Intelligent conversational responses (`api/v1/ai_agent.py`, `modules/ai_agent/ai_gateway.py`) with customizable agent settings and personas.
- **Unified Inbox & CRM:** Real-time WebSocket-powered inbox (`api/v1/inbox.py`, `api/v1/websocket.py`) and contact/lead management (`api/v1/contacts.py`).
- **Analytics, Billing & Admin:** Built-in metrics tracking (`api/v1/analytics.py`), subscription/billing endpoints (`api/v1/billing.py`), and administrative controls (`api/v1/admin.py`).
- **Authentication & Security:** JWT/token-based authentication and route protection (`api/v1/auth.py`, `core/security.py`).

### Cross-Platform Frontend (`frontend/`)
- **Clean Architecture (Feature-First):** Modular Flutter codebase organized into `core/` (networking with Dio, GoRouter, theming, secure storage) and `features/`.
- **Core Modules:**
  - **Dashboard:** Metrics cards, quick actions bar, and recent session overviews.
  - **Automations:** Visual trigger and response workflow builder.
  - **Inbox:** Live chat interface for managing automated and manual DM threads.
  - **AI Agent:** Configuration and prompt tuning views (`ai_agent_settings_view.dart`).
  - **Instagram Accounts & Contacts:** Multi-account connection management and lead directory.
  - **Live Audience Experience & Realtime Sessions:** Interactive presenter HUD, live polls, Q&A dialogs, and WebSocket-synced audience participation views.
  - **Settings:** Admin dashboard and billing management.

---

## Project Structure

```text
InstantDM/
├── .github/workflows/
│   └── ci_cd.yml                 # Automated CI/CD pipeline
├── backend/
│   ├── app/
│   │   ├── api/v1/               # REST & WebSocket endpoints (auth, meta, inbox, automations, ai_agent, etc.)
│   │   ├── core/                 # Security & core utilities
│   │   ├── engine/               # Rule evaluator & rate limiter
│   │   ├── integrations/meta/    # Meta/Instagram API client
│   │   ├── modules/ai_agent/     # AI Gateway integration
│   │   ├── schemas/              # Pydantic request/response schemas
│   │   └── main.py               # FastAPI application entrypoint
│   ├── tests/                    # Pytest unit & API test suite
│   ├── Dockerfile                # Backend container definition
│   ├── pytest.ini                # Pytest configuration
│   └── requirements.txt          # Python dependencies
├── frontend/
│   ├── android/                  # Android native configuration
│   ├── assets/                   # App icons and branding assets
│   ├── lib/
│   │   ├── core/                 # Config, DI, router, Dio client, storage, theme, reusable widgets
│   │   ├── features/             # Feature modules (ai_agent, audience_experience, auth, automations, contacts, dashboard, inbox, instagram_accounts, presentation, realtime_session, settings)
│   │   ├── main.dart             # Default entrypoint
│   │   ├── main_dev.dart         # Development environment entrypoint
│   │   └── main_prod.dart        # Production environment entrypoint
│   ├── test/                     # Flutter widget & unit tests
│   └── pubspec.yaml              # Dart/Flutter dependencies
├── nginx/
│   └── nginx.conf                # Reverse proxy configuration
├── .env.example                  # Environment variable template
├── DEVELOPMENT_GUIDE.md          # Detailed developer setup & workflow guide
└── docker-compose.yml            # Multi-container orchestration
```

---

## Getting Started

### Prerequisites
- **Docker & Docker Compose** (recommended for full-stack deployment)
- **Python 3.10+** (for local backend development)
- **Flutter SDK** (for running/building the frontend app)

### 1. Environment Configuration
Copy the example environment file and populate your Meta App credentials, API keys, and database/secret configurations:

```bash
cp .env.example .env
```

### 2. Running with Docker Compose
Spin up the backend API, Nginx reverse proxy, and supporting services:

```bash
docker-compose up --build -d
```

### 3. Local Backend Development
If running the FastAPI server outside Docker:

```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

### 4. Local Frontend Development
Run the Flutter application using either the development or production flavor:

```bash
cd frontend
flutter pub get

# Run Development build
flutter run -t lib/main_dev.dart

# Run Production build
flutter run -t lib/main_prod.dart
```

---

## Testing

### Backend Tests
Run the Pytest suite from the `backend/` directory:

```bash
cd backend
pytest
```

### Frontend Tests
Run Flutter unit and widget tests from the `frontend/` directory:

```bash
cd frontend
flutter test
```

---

## Additional Documentation
For deeper architectural details, API conventions, and contribution guidelines, refer to [`DEVELOPMENT_GUIDE.md`](DEVELOPMENT_GUIDE.md).