from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api.v1.auth import router as auth_router
from app.api.v1.meta import router as meta_router
from app.api.v1.automations import router as automations_router
from app.api.v1.inbox import router as inbox_router
from app.api.v1.contacts import router as contacts_router
from app.api.v1.analytics import router as analytics_router
from app.api.v1.billing import router as billing_router
from app.api.v1.admin import router as admin_router
from app.api.v1.ai_agent import router as ai_router
from app.api.v1.websocket import router as websocket_router

app = FastAPI(
    title="InstantDM API Server",
    description="Production-Grade Instagram DM Automation Platform API Engine",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(auth_router, prefix="/api/v1")
app.include_router(meta_router, prefix="/api/v1")
app.include_router(automations_router, prefix="/api/v1")
app.include_router(inbox_router, prefix="/api/v1")
app.include_router(contacts_router, prefix="/api/v1")
app.include_router(analytics_router, prefix="/api/v1")
app.include_router(billing_router, prefix="/api/v1")
app.include_router(admin_router, prefix="/api/v1")
app.include_router(ai_router, prefix="/api/v1")
app.include_router(websocket_router)

@app.get("/health", tags=["Health"])
async def health_check():
    return {
        "status": "healthy",
        "service": "InstantDM API",
        "version": "1.0.0"
    }

@app.get("/api/v1/info", tags=["Info"])
async def get_info():
    return {
        "name": "InstantDM Backend Engine",
        "status": "running",
        "stack": ["FastAPI", "PostgreSQL", "Redis", "RabbitMQ", "Meilisearch", "MinIO"]
    }
