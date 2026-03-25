import httpx
import time
import subprocess
import sys
import os
import signal

def test_api():
    # Set up env
    env = os.environ.copy()
    
    # Start server
    print("Starting uvicorn server...")
    cwd = r"C:\vs code web dev\flutter app\ai_life_simulator"
    proc = subprocess.Popen([sys.executable, "-m", "uvicorn", "backend.main:app", "--port", "8000"], cwd=cwd, env=env)
    time.sleep(3) # Give it time to start
    
    try:
        with httpx.Client(base_url="http://127.0.0.1:8000/api") as client:
            print("Ping root to ensure it's up")
            try:
                res = httpx.get("http://127.0.0.1:8000/")
                print("Server up:", res.status_code)
            except Exception as e:
                print("Server failed to start:", e)
                return

            print("Creating user and player...")
            res_user = client.post("/create_user", json={"email": "test_user_verification@example.com", "password": "password"})
            user_id = res_user.json()["_id"]
            res = client.post("/create_player", json={"user_id": user_id})
            
            if res.status_code != 200:
                print("Failed to create player. MongoDB running?", res.text)
                return
                
            player_id = res.json()["_id"]
            
            print("Getting decisions...")
            res = client.get(f"/get_decisions/{player_id}")
            if res.status_code != 200:
                print("Failed to get decisions:", res.text)
                return
            options = res.json()["options"]
            
            print(f"Simulating decision: {options[0]['decision_type']}...")
            res = client.post("/simulate_decision", json={
                "player_id": player_id,
                "decision_type": options[0]['decision_type']
            })
            if res.status_code != 200:
                print("Simulation failed:", res.text)
                return
                
            print("Simulation output:", res.json()["logs"])
            print("ALL API TESTS PASSED SUCCESSFULLY!")
    finally:
        # cleanup
        proc.kill()

if __name__ == "__main__":
    test_api()
