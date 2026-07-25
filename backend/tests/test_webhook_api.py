from fastapi.testclient import TestClient
from app.main import app
from app.integrations.meta.client import META_WEBHOOK_VERIFY_TOKEN

client = TestClient(app)

def test_meta_webhook_challenge_success():
    """Verify Meta Webhook GET Challenge verification succeeds with valid verify token."""
    params = {
        "hub.mode": "subscribe",
        "hub.challenge": "123456789",
        "hub.verify_token": META_WEBHOOK_VERIFY_TOKEN,
    }
    res = client.get("/api/v1/webhooks/instagram", params=params)
    assert res.status_code == 200
    assert res.text == "123456789"

def test_meta_webhook_challenge_failure():
    """Verify Meta Webhook GET Challenge fails when verify token is invalid."""
    params = {
        "hub.mode": "subscribe",
        "hub.challenge": "123456789",
        "hub.verify_token": "invalid_verify_token",
    }
    res = client.get("/api/v1/webhooks/instagram", params=params)
    assert res.status_code == 403
