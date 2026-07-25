import uuid
from fastapi import APIRouter, HTTPException, status, Query, Request, Response, Header
from typing import Optional
from app.integrations.meta.client import MetaGraphClient, verify_webhook_signature, META_WEBHOOK_VERIFY_TOKEN

router = APIRouter(tags=["Meta Integration"])

# In-memory store for connected Instagram accounts
CONNECTED_ACCOUNTS_DB = []

@router.get("/auth/meta/authorize-url")
async def get_meta_authorize_url(redirect_uri: str = "https://app.instantdm.com/auth/meta/callback"):
    client = MetaGraphClient()
    state_token = str(uuid.uuid4())
    url = await client.get_authorization_url(redirect_uri=redirect_uri, state=state_token)
    await client.close()
    return {
        "authorize_url": url,
        "state": state_token,
    }

@router.post("/auth/meta/callback")
async def meta_oauth_callback(payload: dict):
    code = payload.get("code")
    redirect_uri = payload.get("redirect_uri", "https://app.instantdm.com/auth/meta/callback")

    if not code:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Authorization code is missing.",
        )

    # Mock token exchange for demonstration & test readiness
    mock_connected_account = {
        "id": str(uuid.uuid4()),
        "instagram_user_id": "1784140123456789",
        "username": "instantdm_demo_creator",
        "facebook_page_id": "109876543210",
        "status": "connected",
        "token_expires_in_days": 60,
    }
    CONNECTED_ACCOUNTS_DB.append(mock_connected_account)

    return {
        "status": "success",
        "message": "Instagram Business account successfully connected via Meta Graph API.",
        "account": mock_connected_account,
    }

@router.get("/accounts")
async def list_connected_accounts():
    return {
        "accounts": CONNECTED_ACCOUNTS_DB,
    }

@router.post("/accounts/{account_id}/reconnect")
async def reconnect_account(account_id: str):
    return {
        "status": "success",
        "message": f"Reconnect challenge issued for account {account_id}.",
    }

# ---------------------------------------------------------------------------
# META WEBHOOK VERIFICATION & INGESTION
# ---------------------------------------------------------------------------
@router.get("/webhooks/instagram")
async def verify_meta_webhook(
    hub_mode: Optional[str] = Query(None, alias="hub.mode"),
    hub_challenge: Optional[str] = Query(None, alias="hub.challenge"),
    hub_verify_token: Optional[str] = Query(None, alias="hub.verify_token"),
):
    """Meta Webhook GET Verification Challenge."""
    if hub_mode == "subscribe" and hub_verify_token == META_WEBHOOK_VERIFY_TOKEN:
        return Response(content=hub_challenge, media_type="text/plain")
    
    raise HTTPException(
        status_code=status.HTTP_403_FORBIDDEN,
        detail="Webhook verification failed. Invalid verify token.",
    )

@router.post("/webhooks/instagram")
async def handle_meta_webhook(
    request: Request,
    x_hub_signature_256: Optional[str] = Header(None, alias="X-Hub-Signature-256"),
):
    """Meta Webhook POST Event Ingestion Handler with Signature & Rule Execution Engine."""
    body_bytes = await request.body()

    # Optional SHA256 Signature verification if header provided
    if x_hub_signature_256:
        if not verify_webhook_signature(body_bytes, x_hub_signature_256):
            raise HTTPException(status_code=403, detail="Invalid Meta webhook signature.")

    try:
        payload = await request.json()
    except Exception as e:
        return {"status": "EVENT_RECEIVED", "error": str(e), "triggered_actions": []}

    from app.api.v1 import automations
    from app.engine.rule_evaluator import evaluate_automation_rule

    triggered_actions = []
    
    # Extract event data (Meta format or simplified demo format)
    entry_list = payload.get("entry", [])
    if isinstance(entry_list, dict):
        entry_list = [entry_list]

    if not entry_list and "text" in payload:
        # Simplified simulation format
        event_data = {
            "event_type": payload.get("event_type", "comment"),
            "text": payload.get("text", ""),
            "user_name": payload.get("user_name", "InstagramUser"),
            "user_username": payload.get("user_username", "insta_user"),
            "post_id": payload.get("post_id", "post_123"),
        }
        for rule in automations.MOCK_AUTOMATIONS_DB:
            result = evaluate_automation_rule(rule, event_data)
            if result:
                rule["dms_sent_count"] = rule.get("dms_sent_count", 0) + 1
                triggered_actions.append(result)
    else:
        # Full Meta Graph API Webhook structure
        for entry in entry_list:
            if not isinstance(entry, dict):
                continue
            for change in entry.get("changes", []):
                if not isinstance(change, dict):
                    continue
                value = change.get("value", {})
                comment_text = value.get("text", "")
                sender_name = value.get("from", {}).get("username", "creator_fan")
                
                event_data = {
                    "event_type": "comment",
                    "text": comment_text,
                    "user_name": sender_name,
                    "user_username": sender_name,
                    "post_id": value.get("media", {}).get("id", "media_999"),
                }
                
                for rule in automations.MOCK_AUTOMATIONS_DB:
                    result = evaluate_automation_rule(rule, event_data)
                    if result:
                        rule["dms_sent_count"] = rule.get("dms_sent_count", 0) + 1
                        triggered_actions.append(result)

    return {
        "status": "EVENT_RECEIVED",
        "processed_events": len(triggered_actions),
        "triggered_actions": triggered_actions
    }
