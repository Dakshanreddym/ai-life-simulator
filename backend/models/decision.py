from pydantic import BaseModel, Field
from datetime import datetime, timezone

class Decision(BaseModel):
    id: str = Field(..., alias="_id")
    player_id: str
    decision_type: str
    age: int
    outcome: dict
    timestamp: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class DecisionCreate(BaseModel):
    player_id: str
    decision_type: str
