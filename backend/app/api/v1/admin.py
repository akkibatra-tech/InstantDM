from fastapi import APIRouter, HTTPException, status
from pydantic import BaseModel
from typing import List, Dict, Any

router = APIRouter(prefix="/admin", tags=["Admin Portal"])

class UpdateFeatureFlagRequest(BaseModel):
    flag_key: str
    is_enabled: bool

MOCK_GLOBAL_STATS = {
    "total_users": 1850,
    "active_subscribers": 420,
    "mrr_usd": 18450.00,
    "connected_ig_accounts": 612,
    "total_dms_dispatched_platform": 1284000,
    "system_health": "100% Operational",
}

MOCK_FEATURE_FLAGS = [
    {"key": "gemini_ai_v15_flash", "name": "Gemini 1.5 Flash AI Assistant", "enabled": True},
    {"key": "stripe_payment_links", "name": "In-DM Stripe Payment Links", "enabled": False},
    {"key": "whatsapp_business_api", "name": "WhatsApp Multi-channel Inbox", "enabled": False},
    {"key": "pgvector_rag_search", "name": "PostgreSQL Vector RAG Search", "enabled": True},
]

MOCK_ADMIN_LOGS = [
    {"id": "log-1", "timestamp": "2026-07-25T13:45:00Z", "level": "INFO", "service": "meta_webhook", "message": "Meta Webhook batch processed: 142 events in 42ms."},
    {"id": "log-2", "timestamp": "2026-07-25T13:30:00Z", "level": "WARN", "service": "token_renew", "message": "Token for @fitness_brand expiring in 6 days. Auto-renewal queued."},
]

@router.get("/dashboard")
async def get_admin_dashboard():
    return {"stats": MOCK_GLOBAL_STATS}

@router.get("/feature-flags")
async def get_feature_flags():
    return {"feature_flags": MOCK_FEATURE_FLAGS}

@router.post("/feature-flags")
async def update_feature_flag(payload: UpdateFeatureFlagRequest):
    for flag in MOCK_FEATURE_FLAGS:
        if flag["key"] == payload.flag_key:
            flag["enabled"] = payload.is_enabled
            return {"status": "success", "flag": flag}
    raise HTTPException(status_code=404, detail="Feature flag key not found.")

@router.get("/logs")
async def get_system_logs():
    return {"logs": MOCK_ADMIN_LOGS}
