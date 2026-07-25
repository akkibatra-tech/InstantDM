import pytest
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health_check():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json()["status"] == "healthy"

def test_user_registration_and_login():
    # 1. Register User
    reg_payload = {
        "email": "testcreator@instantdm.com",
        "password": "SecurePassword123!",
        "full_name": "Test Creator",
    }
    reg_res = client.post("/api/v1/auth/register", json=reg_payload)
    assert reg_res.status_code == 201
    reg_data = reg_res.json()
    assert "access_token" in reg_data
    assert "refresh_token" in reg_data
    assert reg_data["email"] == "testcreator@instantdm.com"

    # 2. Login User
    login_payload = {
        "email": "testcreator@instantdm.com",
        "password": "SecurePassword123!",
    }
    login_res = client.post("/api/v1/auth/login", json=login_payload)
    assert login_res.status_code == 200
    assert "access_token" in login_res.json()

def test_invalid_login_credentials():
    login_payload = {
        "email": "nonexistent@instantdm.com",
        "password": "WrongPassword!",
    }
    res = client.post("/api/v1/auth/login", json=login_payload)
    assert res.status_code == 401
