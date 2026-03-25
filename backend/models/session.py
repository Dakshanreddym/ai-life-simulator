from pydantic import BaseModel, Field

class Session(BaseModel):
    id: str = Field(..., alias="_id")
    player_id: str
    start_age: int
    end_age: int
    final_wealth: float
    achievements: list[str] = []
