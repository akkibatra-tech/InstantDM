from fastapi import APIRouter, HTTPException, status
from pydantic import BaseModel, Field
from typing import Optional, List, Dict, Any
from app.modules.ai_agent.ai_gateway import AIGatewayService

router = APIRouter(prefix="/ai", tags=["Optional AI Module"])

class AIConfigUpdateRequest(BaseModel):
    ai_agent_enabled: bool = Field(default=False)
    brand_persona_prompt: str = Field(
        default="You are a helpful and polite brand assistant.",
        example="You are a helpful and polite brand assistant for InstantDM.",
    )
    confidence_threshold: float = Field(default=0.75, ge=0.0, le=1.0)
    auto_hand_off_on_spam: bool = Field(default=True)

class SuggestReplyRequest(BaseModel):
    user_message: str = Field(..., example="Price kitna hai guide ka?")

MOCK_AI_CONFIG = {
    "ai_agent_enabled": True,
    "brand_persona_prompt": "You are an enthusiastic fitness brand assistant. Answer user queries politely in Hinglish or English.",
    "confidence_threshold": 0.75,
    "auto_hand_off_on_spam": True,
    "supported_languages": ["English", "Hinglish", "Spanish"],
}

@router.get("/config")
async def get_ai_config():
    return {"config": MOCK_AI_CONFIG}

@router.post("/config")
async def update_ai_config(payload: AIConfigUpdateRequest):
    MOCK_AI_CONFIG["ai_agent_enabled"] = payload.ai_agent_enabled
    MOCK_AI_CONFIG["brand_persona_prompt"] = payload.brand_persona_prompt
    MOCK_AI_CONFIG["confidence_threshold"] = payload.confidence_threshold
    MOCK_AI_CONFIG["auto_hand_off_on_spam"] = payload.auto_hand_off_on_spam
    return {"status": "success", "config": MOCK_AI_CONFIG}

@router.post("/suggest-reply")
async def suggest_reply(payload: SuggestReplyRequest):
    gateway = AIGatewayService()
    result = await gateway.generate_suggested_reply(
        user_message=payload.user_message,
        system_prompt=MOCK_AI_CONFIG["brand_persona_prompt"],
    )
    return result
