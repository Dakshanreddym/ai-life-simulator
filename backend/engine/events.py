import random

RANDOM_EVENTS = [
    {"event_name": "Job Promotion", "impact_wealth": 15000, "impact_stress": 10, "impact_happiness": 15, "probability": 0.1},
    {"event_name": "Market Crash", "impact_wealth": -20000, "impact_stress": 25, "impact_happiness": -20, "probability": 0.05},
    {"event_name": "Startup Funding", "impact_wealth": 100000, "impact_stress": 15, "impact_happiness": 20, "probability": 0.02},
    {"event_name": "Visa Approval", "impact_wealth": -5000, "impact_stress": -10, "impact_happiness": 30, "probability": 0.05},
    {"event_name": "Layoffs", "impact_wealth": -10000, "impact_stress": 40, "impact_happiness": -30, "probability": 0.08},
    {"event_name": "Inheritance", "impact_wealth": 50000, "impact_stress": -5, "impact_happiness": 10, "probability": 0.01},
    {"event_name": "Health Issue", "impact_wealth": -15000, "impact_stress": 30, "impact_happiness": -20, "probability": 0.05},
]

def trigger_random_event():
    # Evaluate probability
    for event in RANDOM_EVENTS:
        if random.random() < event["probability"]:
            return event
    return None
