import os
import hmac
import hashlib
import base64
from typing import Dict, Any, Optional, List
import httpx

GRAPH_API_VERSION = "v19.0"
GRAPH_API_BASE_URL = f"https://graph.facebook.com/{GRAPH_API_VERSION}"

def get_meta_app_id() -> str:
    return os.getenv("META_APP_ID", "1608394360866168")

def get_meta_app_secret() -> str:
    return os.getenv("META_APP_SECRET", "ed3af27bc280adee7a209cf17a554864ed3af27bc280adee7a209cf17a554864")

def get_meta_webhook_verify_token() -> str:
    return os.getenv("META_WEBHOOK_VERIFY_TOKEN", "instantdm_verify_token_2026")

META_APP_ID = get_meta_app_id()
META_APP_SECRET = get_meta_app_secret()
META_WEBHOOK_VERIFY_TOKEN = get_meta_webhook_verify_token()

def verify_webhook_signature(payload_bytes: bytes, signature_header: str) -> bool:
    """Verify Meta Webhook X-Hub-Signature-256 HMAC SHA-256 header."""
    if not signature_header or not signature_header.startswith("sha256="):
        return False
    expected_hash = signature_header.split("sha256=")[1]
    calculated_hash = hmac.new(
        key=get_meta_app_secret().encode("utf-8"),
        msg=payload_bytes,
        digestmod=hashlib.sha256,
    ).hexdigest()
    return hmac.compare_digest(expected_hash, calculated_hash)

class MetaGraphClient:
    """Official Meta Graph API v19.0 Client."""

    def __init__(self, page_access_token: Optional[str] = None):
        self.page_access_token = page_access_token
        self.client = httpx.AsyncClient(timeout=10.0)

    async def get_authorization_url(self, redirect_uri: str, state: str) -> str:
        """Construct official Meta OAuth authorization URL."""
        scopes = [
            "instagram_basic",
            "instagram_manage_messages",
            "pages_manage_metadata",
            "pages_read_engagement",
        ]
        scope_str = ",".join(scopes)
        return (
            f"https://www.facebook.com/{GRAPH_API_VERSION}/dialog/oauth?"
            f"client_id={get_meta_app_id()}&"
            f"redirect_uri={redirect_uri}&"
            f"state={state}&"
            f"scope={scope_str}&"
            f"response_type=code"
        )

    async def exchange_code_for_long_lived_token(self, code: str, redirect_uri: str) -> Dict[str, Any]:
        """Exchange auth code for short-lived user token, then exchange for 60-day long-lived token."""
        # 1. Exchange code for short-lived token
        short_token_url = f"{GRAPH_API_BASE_URL}/oauth/access_token"
        params = {
            "client_id": META_APP_ID,
            "client_secret": META_APP_SECRET,
            "redirect_uri": redirect_uri,
            "code": code,
        }
        res = await self.client.get(short_token_url, params=params)
        if res.status_code != 200:
            raise ValueError(f"Failed to exchange code: {res.text}")
        short_lived_token = res.json().get("access_token")

        # 2. Exchange short-lived token for 60-day long-lived token
        long_token_url = f"{GRAPH_API_BASE_URL}/oauth/access_token"
        long_params = {
            "grant_type": "fb_exchange_token",
            "client_id": META_APP_ID,
            "client_secret": META_APP_SECRET,
            "fb_exchange_token": short_lived_token,
        }
        res_long = await self.client.get(long_token_url, params=long_params)
        if res_long.status_code != 200:
            raise ValueError(f"Failed long-lived token exchange: {res_long.text}")

        return res_long.json()

    async def fetch_connected_instagram_accounts(self, user_access_token: str) -> List[Dict[str, Any]]:
        """Fetch Facebook Pages and their connected Instagram Business/Creator accounts."""
        url = f"{GRAPH_API_BASE_URL}/me/accounts"
        params = {
            "fields": "id,name,access_token,instagram_business_account{id,username,name,profile_picture_url}",
            "access_token": user_access_token,
        }
        res = await self.client.get(url, params=params)
        if res.status_code != 200:
            raise ValueError(f"Failed to fetch Facebook Pages: {res.text}")

        pages_data = res.json().get("data", [])
        connected_accounts = []

        for page in pages_data:
            ig_acc = page.get("instagram_business_account")
            if ig_acc:
                connected_accounts.append({
                    "facebook_page_id": page["id"],
                    "facebook_page_name": page["name"],
                    "page_access_token": page["access_token"],
                    "instagram_user_id": ig_acc["id"],
                    "username": ig_acc.get("username"),
                    "name": ig_acc.get("name"),
                    "profile_picture_url": ig_acc.get("profile_picture_url"),
                })

        return connected_accounts

    async def send_direct_message(self, recipient_id: str, message_text: str) -> Dict[str, Any]:
        """Send Direct DM to an Instagram user using Meta Graph API."""
        if not self.page_access_token:
            raise ValueError("Page Access Token required to send messages.")

        url = f"{GRAPH_API_BASE_URL}/me/messages"
        payload = {
            "recipient": {"id": recipient_id},
            "message": {"text": message_text},
        }
        headers = {"Authorization": f"Bearer {self.page_access_token}"}
        res = await self.client.post(url, json=payload, headers=headers)
        return res.json()

    async def close(self):
        await self.client.aclose()
