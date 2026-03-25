from pydantic import BaseModel, Field
from typing import Optional

class Player(BaseModel):
    id: str = Field(..., alias="_id")
    user_id: str
    age: int = 18
    wealth: float = 5000.0  # Starting money
    skills: float = 10.0
    happiness: float = 80.0
    stress: float = 20.0
    career: str = "Student"
    country: str = "USA"

class PlayerCreate(BaseModel):
    user_id: str
