import uuid
from fastapi import APIRouter, HTTPException, status
from pydantic import BaseModel, Field
from typing import List, Optional, Dict, Any

router = APIRouter(prefix="/automations", tags=["Automations Engine"])

class CreateAutomationRequest(BaseModel):
    name: str = Field(..., example="Reel Comment to DM Guide")
    trigger_type: str = Field(..., example="comment_keyword")
    keywords: List[str] = Field(default_factory=list, example=["DEMO", "PRICE"])
    match_type: str = Field(default="contains", example="contains")
    response_text: str = Field(..., example="Hey {{user.name}}, here is your requested guide link: https://idm.link/demo")
    delay_seconds: int = Field(default=0)

MOCK_AUTOMATIONS_DB = [
    {
        "id": "auto-101",
        "name": "Reel Viral Comment DM",
        "trigger_type": "comment_keyword",
        "keywords": ["DEMO", "FIT"],
        "match_type": "contains",
        "response_text": "Hey {{user.name}}, thanks for commenting! Here is your link: https://idm.link/demo",
        "is_active": True,
        "dms_sent_count": 1420,
    }
]

@router.get("")
async def list_automations():
    return {"automations": MOCK_AUTOMATIONS_DB}

@router.post("", status_code=status.HTTP_201_CREATED)
async def create_automation(payload: CreateAutomationRequest):
    new_auto = {
        "id": str(uuid.uuid4()),
        "name": payload.name,
        "trigger_type": payload.trigger_type,
        "keywords": payload.keywords,
        "match_type": payload.match_type,
        "response_text": payload.response_text,
        "delay_seconds": payload.delay_seconds,
        "is_active": True,
        "dms_sent_count": 0,
    }
    MOCK_AUTOMATIONS_DB.append(new_auto)
    return new_auto

@router.delete("/{automation_id}")
async def delete_automation(automation_id: str):
    global MOCK_AUTOMATIONS_DB
    MOCK_AUTOMATIONS_DB = [a for a in MOCK_AUTOMATIONS_DB if a["id"] != automation_id]
    return {"status": "success", "message": f"Automation {automation_id} deleted."}
