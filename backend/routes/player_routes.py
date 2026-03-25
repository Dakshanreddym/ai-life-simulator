import uuid
from fastapi import APIRouter, HTTPException, Depends
from motor.motor_asyncio import AsyncIOMotorDatabase
from pydantic import BaseModel
from typing import List
from ..database import get_db
from ..models.player import Player, PlayerCreate
from ..models.decision import DecisionCreate, Decision
from ..models.user import UserCreate, User
from ..engine.simulation import get_yearly_decisions, simulate_decision

router = APIRouter()

@router.post("/create_user", response_model=User)
async def create_user(user: UserCreate, db: AsyncIOMotorDatabase = Depends(get_db)):
    new_user = User(
        _id=str(uuid.uuid4()),
        email=user.email,
        password_hash=user.password # In production, hash this
    )
    await db["users"].insert_one(new_user.model_dump(by_alias=True))
    return new_user

@router.post("/create_player", response_model=Player)
async def create_player(player_create: PlayerCreate, db: AsyncIOMotorDatabase = Depends(get_db)):
    # Check if user exists
    user = await db["users"].find_one({"_id": player_create.user_id})
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
        
    new_player = Player(
        _id=str(uuid.uuid4()),
        user_id=player_create.user_id
    )
    await db["players"].insert_one(new_player.model_dump(by_alias=True))
    return new_player

@router.get("/player_stats/{player_id}", response_model=Player)
async def get_player_stats(player_id: str, db: AsyncIOMotorDatabase = Depends(get_db)):
    player_data = await db["players"].find_one({"_id": player_id})
    if not player_data:
        raise HTTPException(status_code=404, detail="Player not found")
    return Player(**player_data)

@router.get("/get_decisions/{player_id}")
async def get_decisions(player_id: str, db: AsyncIOMotorDatabase = Depends(get_db)):
    player_data = await db["players"].find_one({"_id": player_id})
    if not player_data:
        raise HTTPException(status_code=404, detail="Player not found")
    
    player = Player(**player_data)
    options = get_yearly_decisions(player)
    return {"options": options}

class SimulateRequest(BaseModel):
    player_id: str
    decision_type: str

@router.post("/simulate_decision")
async def post_simulate_decision(req: SimulateRequest, db: AsyncIOMotorDatabase = Depends(get_db)):
    player_data = await db["players"].find_one({"_id": req.player_id})
    if not player_data:
        raise HTTPException(status_code=404, detail="Player not found")
        
    player = Player(**player_data)
    
    # Simulate
    result = simulate_decision(player, req.decision_type)
    updated_player = result["player"]
    logs = result["logs"]
    
    # Save decision to db
    decision_record = Decision(
        _id=str(uuid.uuid4()),
        player_id=player.id,
        decision_type=req.decision_type,
        age=player.age - 1,
        outcome={"logs": logs}
    )
    await db["decisions"].insert_one(decision_record.model_dump(by_alias=True))
    
    # Update player in db
    await db["players"].replace_one({"_id": player.id}, updated_player.model_dump(by_alias=True))
    
    return {
        "player": updated_player,
        "logs": logs
    }

@router.get("/leaderboard")
async def get_leaderboard(db: AsyncIOMotorDatabase = Depends(get_db)):
    # Top 10 by wealth
    cursor = db["players"].find().sort("wealth", -1).limit(10)
    players = await cursor.to_list(length=10)
    return {"leaderboard": [Player(**p) for p in players]}
