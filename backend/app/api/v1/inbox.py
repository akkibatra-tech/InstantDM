import uuid
from datetime import datetime, timezone
from fastapi import APIRouter, HTTPException, status, Query
from pydantic import BaseModel, Field
from typing import List, Optional, Dict, Any

router = APIRouter(prefix="/inbox", tags=["Unified Reply Desk"])

class SendMessageRequest(BaseModel):
    text: str = Field(..., example="Hi Sarah, here is your custom workout plan!")

class AddNoteRequest(BaseModel):
    note: str = Field(..., example="Client interested in $500 coaching package.")

class AssignAgentRequest(BaseModel):
    agent_id: str

MOCK_CONVERSATIONS_DB = [
    {
        "id": "conv-201",
        "contact_username": "sarah_fit",
        "contact_name": "Sarah Miller",
        "contact_avatar": "",
        "status": "needs_human",
        "is_ai_paused": True,
        "is_pinned": True,
        "unread_count": 2,
        "tags": ["High Ticket Lead", "Course Sale"],
        "assigned_agent": "Alex Vance",
        "last_message": "Can I get a custom coaching plan?",
        "last_message_at": "2026-07-25T13:40:00Z",
    },
    {
        "id": "conv-202",
        "contact_username": "john_d2c",
        "contact_name": "John Doe",
        "contact_avatar": "",
        "status": "open",
        "is_ai_paused": False,
        "is_pinned": False,
        "unread_count": 0,
        "tags": ["Coupon Claimed"],
        "assigned_agent": None,
        "last_message": "Bot: Your 15% coupon code is FIT15",
        "last_message_at": "2026-07-25T12:15:00Z",
    }
]

MOCK_MESSAGES_DB = {
    "conv-201": [
        {
            "id": "msg-1",
            "sender_type": "user",
            "content": "Hey! I commented FIT on your Reel.",
            "created_at": "2026-07-25T13:38:00Z",
        },
        {
            "id": "msg-2",
            "sender_type": "bot",
            "content": "InstantDM Bot: Hey Sarah! Here is your free guide: https://idm.link/fit",
            "created_at": "2026-07-25T13:38:02Z",
        },
        {
            "id": "msg-3",
            "sender_type": "user",
            "content": "Can I get a custom coaching plan?",
            "created_at": "2026-07-25T13:40:00Z",
        },
    ]
}

MOCK_NOTES_DB = {
    "conv-201": [
        {
            "id": "note-1",
            "author": "Alex Vance",
            "content": "User wants 1-on-1 coaching package details.",
            "created_at": "2026-07-25T13:41:00Z",
        }
    ]
}

@router.get("/conversations")
async def list_conversations(
    status_filter: Optional[str] = Query(None, alias="status"),
    search_query: Optional[str] = Query(None, alias="q"),
):
    results = MOCK_CONVERSATIONS_DB
    if status_filter:
        results = [c for c in results if c["status"] == status_filter]
    if search_query:
        q_clean = search_query.lower()
        results = [
            c for c in results
            if q_clean in c["contact_username"].lower() or q_clean in c["contact_name"].lower()
        ]
    return {"conversations": results}

@router.get("/conversations/{conversation_id}/messages")
async def get_messages(conversation_id: str):
    messages = MOCK_MESSAGES_DB.get(conversation_id, [])
    notes = MOCK_NOTES_DB.get(conversation_id, [])
    return {"messages": messages, "internal_notes": notes}

@router.post("/conversations/{conversation_id}/messages")
async def send_agent_message(conversation_id: str, payload: SendMessageRequest):
    new_msg = {
        "id": str(uuid.uuid4()),
        "sender_type": "human_agent",
        "content": payload.text,
        "created_at": datetime.now(timezone.utc).isoformat(),
    }
    if conversation_id not in MOCK_MESSAGES_DB:
        MOCK_MESSAGES_DB[conversation_id] = []
    MOCK_MESSAGES_DB[conversation_id].append(new_msg)

    return {"status": "success", "message": new_msg}

@router.post("/conversations/{conversation_id}/notes")
async def add_internal_note(conversation_id: str, payload: AddNoteRequest):
    new_note = {
        "id": str(uuid.uuid4()),
        "author": "Current Agent",
        "content": payload.note,
        "created_at": datetime.now(timezone.utc).isoformat(),
    }
    if conversation_id not in MOCK_NOTES_DB:
        MOCK_NOTES_DB[conversation_id] = []
    MOCK_NOTES_DB[conversation_id].append(new_note)

    return {"status": "success", "note": new_note}

@router.post("/conversations/{conversation_id}/assign")
async def assign_agent(conversation_id: str, payload: AssignAgentRequest):
    for c in MOCK_CONVERSATIONS_DB:
        if c["id"] == conversation_id:
            c["assigned_agent"] = payload.agent_id
            return {"status": "success", "assigned_agent": payload.agent_id}
    raise HTTPException(status_code=404, detail="Conversation not found.")
