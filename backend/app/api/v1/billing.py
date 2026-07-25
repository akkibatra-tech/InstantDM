from fastapi import APIRouter, HTTPException, status
from pydantic import BaseModel
from typing import List, Optional, Dict, Any

router = APIRouter(prefix="/billing", tags=["Subscriptions & Billing"])

class ValidateCouponRequest(BaseModel):
    coupon_code: str

MOCK_PLANS = [
    {
        "id": "plan_free",
        "name": "Free Starter",
        "price_monthly": 0,
        "ig_account_limit": 1,
        "dm_monthly_limit": 500,
        "feature_flags": {
            "ai_agent_enabled": False,
            "team_seats_enabled": False,
            "csv_export_enabled": False,
        },
    },
    {
        "id": "plan_starter",
        "name": "Starter",
        "price_monthly": 15,
        "ig_account_limit": 1,
        "dm_monthly_limit": 2500,
        "feature_flags": {
            "ai_agent_enabled": False,
            "team_seats_enabled": False,
            "csv_export_enabled": True,
        },
    },
    {
        "id": "plan_pro",
        "name": "Creator Pro",
        "price_monthly": 29,
        "ig_account_limit": 3,
        "dm_monthly_limit": 10000,
        "feature_flags": {
            "ai_agent_enabled": True,
            "team_seats_enabled": False,
            "csv_export_enabled": True,
        },
    },
    {
        "id": "plan_agency",
        "name": "Agency & Brand",
        "price_monthly": 99,
        "ig_account_limit": 10,
        "dm_monthly_limit": 50000,
        "feature_flags": {
            "ai_agent_enabled": True,
            "team_seats_enabled": True,
            "csv_export_enabled": True,
        },
    },
]

MOCK_ACTIVE_SUBSCRIPTION = {
    "plan_id": "plan_pro",
    "plan_name": "Creator Pro",
    "status": "active",
    "price_monthly": 29,
    "ig_accounts_used": 1,
    "ig_accounts_limit": 3,
    "dms_used": 1420,
    "dms_limit": 10000,
    "renewal_date": "2026-08-25T00:00:00Z",
    "feature_flags": {
        "ai_agent_enabled": True,
        "team_seats_enabled": False,
        "csv_export_enabled": True,
    },
}

MOCK_INVOICES = [
    {
        "id": "inv_20260701",
        "date": "2026-07-01T00:00:00Z",
        "amount": 29.00,
        "status": "paid",
        "download_url": "https://api.instantdm.com/invoices/inv_20260701.pdf",
    }
]

@router.get("/plans")
async def list_plans():
    return {"plans": MOCK_PLANS}

@router.get("/subscription")
async def get_active_subscription():
    return {"subscription": MOCK_ACTIVE_SUBSCRIPTION}

@router.post("/coupons/validate")
async def validate_coupon(payload: ValidateCouponRequest):
    code = payload.coupon_code.upper()
    if code in ["LAUNCH20", "CREATOR50"]:
        discount = 50 if code == "CREATOR50" else 20
        return {
            "valid": True,
            "coupon_code": code,
            "discount_percentage": discount,
            "message": f"{discount}% discount coupon successfully applied!",
        }
    raise HTTPException(
        status_code=status.HTTP_400_BAD_REQUEST,
        detail="Invalid or expired coupon code.",
    )

@router.get("/invoices")
async def list_invoices():
    return {"invoices": MOCK_INVOICES}

@router.get("/referrals")
async def get_referrals_overview():
    return {
        "referral_code": "REF-ALEX2026",
        "share_link": "https://instantdm.com/?ref=REF-ALEX2026",
        "total_referrals_count": 8,
        "commission_earned_usd": 116.00,
    }
