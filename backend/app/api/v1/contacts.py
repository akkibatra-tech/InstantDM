import csv
import io
import uuid
from typing import List, Optional, Dict, Any
from fastapi import APIRouter, HTTPException, status, Query, Response
from pydantic import BaseModel, EmailStr, Field

router = APIRouter(prefix="/contacts", tags=["Lead Management"])

class ContactCreateOrUpdateRequest(BaseModel):
    instagram_scoped_id: str = Field(..., example="igsid_99887766")
    username: str = Field(..., example="sarah_fit")
    email: Optional[EmailStr] = Field(None, example="sarah@fit.com")
    phone: Optional[str] = Field(None, example="+15550192834")
    campaign: Optional[str] = Field(None, example="Reel Comment #FIT2026")
    source: Optional[str] = Field(default="Reel Comment", example="Reel Comment")
    tags: List[str] = Field(default_factory=list, example=["High Ticket Lead", "Course Interest"])
    status: str = Field(default="New", example="New")
    notes: Optional[str] = Field(None, example="Wants 1-on-1 coaching package details.")

MOCK_LEADS_DB = [
    {
        "id": "lead-301",
        "instagram_scoped_id": "igsid_99887766",
        "username": "sarah_fit",
        "full_name": "Sarah Miller",
        "email": "sarah@fit.com",
        "phone": "+15550192834",
        "campaign": "Reel Comment #FIT2026",
        "source": "Reel Comment",
        "tags": ["High Ticket Lead", "Course Interest"],
        "status": "Qualified",
        "notes": "Requested custom workout plan.",
        "created_at": "2026-07-25T13:38:00Z",
    },
    {
        "id": "lead-302",
        "instagram_scoped_id": "igsid_11223344",
        "username": "john_d2c",
        "full_name": "John Doe",
        "email": "john@d2c.com",
        "phone": None,
        "campaign": "Story Mention #DISCOUNT",
        "source": "Story Mention",
        "tags": ["Coupon Claimed"],
        "status": "New",
        "notes": "Claimed 15% discount code.",
        "created_at": "2026-07-25T12:15:00Z",
    }
]

@router.get("")
async def list_contacts(
    search: Optional[str] = Query(None, alias="q"),
    lead_status: Optional[str] = Query(None, alias="status"),
):
    results = MOCK_LEADS_DB
    if lead_status:
        results = [l for l in results if l["status"].lower() == lead_status.lower()]
    if search:
        s_clean = search.lower()
        results = [
            l for l in results
            if s_clean in l["username"].lower() or (l["email"] and s_clean in l["email"].lower())
        ]
    return {"contacts": results, "total": len(results)}

@router.post("", status_code=status.HTTP_200_OK)
async def create_or_upsert_contact(payload: ContactCreateOrUpdateRequest):
    """Upsert Contact with Duplicate Detection via instagram_scoped_id."""
    for existing in MOCK_LEADS_DB:
        if existing["instagram_scoped_id"] == payload.instagram_scoped_id:
            # Duplicate detected -> Update profile fields
            if payload.email:
                existing["email"] = payload.email
            if payload.phone:
                existing["phone"] = payload.phone
            if payload.status:
                existing["status"] = payload.status
            if payload.tags:
                existing["tags"] = list(set(existing["tags"] + payload.tags))
            if payload.notes:
                existing["notes"] = payload.notes
            return {"status": "updated", "action": "duplicate_merged", "contact": existing}

    # New contact registration
    new_contact = {
        "id": str(uuid.uuid4()),
        "instagram_scoped_id": payload.instagram_scoped_id,
        "username": payload.username,
        "full_name": payload.username,
        "email": payload.email,
        "phone": payload.phone,
        "campaign": payload.campaign,
        "source": payload.source,
        "tags": payload.tags,
        "status": payload.status,
        "notes": payload.notes,
        "created_at": "2026-07-25T13:48:00Z",
    }
    MOCK_LEADS_DB.append(new_contact)
    return {"status": "created", "action": "new_lead_captured", "contact": new_contact}

@router.get("/export/csv")
async def export_contacts_csv():
    """Export captured leads to downloadable CSV file format."""
    output = io.StringIO()
    writer = csv.writer(output)

    # Header
    writer.writerow([
        "Lead ID", "Instagram Handle", "Email", "Phone", "Status", "Campaign", "Source", "Tags", "Notes", "Captured Date"
    ])

    for lead in MOCK_LEADS_DB:
        writer.writerow([
            lead["id"],
            lead["username"],
            lead.get("email") or "",
            lead.get("phone") or "",
            lead["status"],
            lead.get("campaign") or "",
            lead.get("source") or "",
            ", ".join(lead.get("tags", [])),
            lead.get("notes") or "",
            lead["created_at"],
        ])

    csv_content = output.getvalue()
    return Response(
        content=csv_content,
        media_type="text/csv",
        headers={"Content-Disposition": "attachment; filename=instantdm_leads_export.csv"},
    )
