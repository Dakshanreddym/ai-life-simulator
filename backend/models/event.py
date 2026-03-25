from pydantic import BaseModel

class Event(BaseModel):
    event_name: str
    impact_wealth: float
    impact_stress: float
    impact_happiness: float
    probability_weight: float = 1.0
