from datetime import datetime, timezone
from pydantic import BaseModel, EmailStr, Field
from typing import Optional

class User(BaseModel):
    id: str = Field(..., alias="_id")
    email: EmailStr
    password_hash: str
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class UserCreate(BaseModel):
    email: EmailStr
    password: str
