import uuid
from fastapi import APIRouter, HTTPException, status, Depends
from fastapi.security import OAuth2PasswordBearer
from app.schemas.auth import (
    UserRegisterRequest,
    UserLoginRequest,
    TokenRefreshRequest,
    ForgotPasswordRequest,
    TokenResponse,
    UserProfileResponse,
)
from app.core.security import (
    hash_password,
    verify_password,
    create_access_token,
    create_refresh_token,
    decode_jwt_token,
)

router = APIRouter(prefix="/auth", tags=["Authentication"])

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/api/v1/auth/login")

# In-memory mock store until DB migration completes
MOCK_USERS_DB = {}

@router.post("/register", response_model=TokenResponse, status_code=status.HTTP_201_CREATED)
async def register(payload: UserRegisterRequest):
    if payload.email.lower() in MOCK_USERS_DB:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="An account with this email address already exists.",
        )
    
    user_id = str(uuid.uuid4())
    hashed_pwd = hash_password(payload.password)
    
    user_data = {
        "id": user_id,
        "email": payload.email.lower(),
        "password_hash": hashed_pwd,
        "full_name": payload.full_name,
        "is_active": True,
    }
    MOCK_USERS_DB[payload.email.lower()] = user_data

    access_token = create_access_token({"sub": user_id, "email": payload.email.lower()})
    refresh_token = create_refresh_token({"sub": user_id, "email": payload.email.lower()})

    return TokenResponse(
        access_token=access_token,
        refresh_token=refresh_token,
        user_id=user_id,
        email=payload.email.lower(),
    )

@router.post("/login", response_model=TokenResponse)
async def login(payload: UserLoginRequest):
    email_clean = payload.email.lower()
    user = MOCK_USERS_DB.get(email_clean)
    
    if not user or not verify_password(payload.password, user["password_hash"]):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid email or password.",
        )

    access_token = create_access_token({"sub": user["id"], "email": email_clean})
    refresh_token = create_refresh_token({"sub": user["id"], "email": email_clean})

    return TokenResponse(
        access_token=access_token,
        refresh_token=refresh_token,
        user_id=user["id"],
        email=email_clean,
    )

@router.post("/refresh", response_model=TokenResponse)
async def refresh_tokens(payload: TokenRefreshRequest):
    token_data = decode_jwt_token(payload.refresh_token)
    if not token_data or token_data.get("type") != "refresh":
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid or expired refresh token.",
        )

    user_id = token_data.get("sub")
    email = token_data.get("email")

    new_access_token = create_access_token({"sub": user_id, "email": email})
    new_refresh_token = create_refresh_token({"sub": user_id, "email": email})

    return TokenResponse(
        access_token=new_access_token,
        refresh_token=new_refresh_token,
        user_id=user_id,
        email=email,
    )

@router.post("/forgot-password")
async def forgot_password(payload: ForgotPasswordRequest):
    return {
        "status": "success",
        "message": f"If an account exists for {payload.email}, a password reset link has been dispatched.",
    }

async def get_current_user(token: str = Depends(oauth2_scheme)) -> UserProfileResponse:
    payload = decode_jwt_token(token)
    if not payload or payload.get("type") != "access":
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid or expired access token.",
        )
    user_id = payload.get("sub")
    email = payload.get("email")
    return UserProfileResponse(id=user_id, email=email, full_name="InstantDM Creator")

@router.get("/me", response_model=UserProfileResponse)
async def get_me(current_user: UserProfileResponse = Depends(get_current_user)):
    return current_user
