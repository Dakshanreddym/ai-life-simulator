import random
from ..models.player import Player
from .financial import calculate_future_wealth
from .happiness import calculate_happiness
from .events import trigger_random_event

def get_yearly_decisions(player: Player):
    # Returns 3 decision options based on player's age/career
    options = [
        {"decision_type": "Take a new Job", "description": "Apply for a better paying job. High stress."},
        {"decision_type": "Start a Startup", "description": "High risk, high reward."},
        {"decision_type": "Invest Money", "description": "Invest in the stock market."},
        {"decision_type": "Move Abroad", "description": "Relocate for better life quality."},
        {"decision_type": "Pursue Higher Education", "description": "Go back to school to improve skills."},
        {"decision_type": "Take a Sabbatical", "description": "Reduce stress and find yourself."},
    ]
    return random.sample(options, 3)

def simulate_decision(player: Player, decision_type: str):
    outcome_log = []
    
    income = 50000
    expenses = 30000
    
    if decision_type == "Start a Startup":
        success_prob = 0.25
        if player.career == "Software Engineer":
            success_prob += 0.1
        
        if random.random() < success_prob:
            income += 2000000
            player.happiness += 15
            player.skills += 10
            player.career = "Startup Founder"
            outcome_log.append("Startup was highly successful! Wealth skyrocketed.")
        else:
            expenses += 200000
            player.stress += 20
            player.skills += 5
            outcome_log.append("Startup failed. Lost money but gained skills.")
            
    elif decision_type == "Take a new Job":
        income += 20000
        player.stress += 10
        player.skills += 5
        outcome_log.append("Secured a new job with a higher salary.")
        
    elif decision_type == "Invest Money":
        expenses += 10000
        outcome_log.append("Invested $10,000 into the market.")
        
    elif decision_type == "Move Abroad":
        expenses += 15000
        player.happiness += 20
        player.stress += 15
        outcome_log.append("Relocated to a new country! Exciting but stressful.")
        
    elif decision_type == "Pursue Higher Education":
        expenses += 40000
        player.skills += 20
        player.stress += 15
        outcome_log.append("Enrolled in a master's program. Skills increased.")
        
    elif decision_type == "Take a Sabbatical":
        income = 0
        player.stress -= 30
        player.happiness += 20
        outcome_log.append("Took a year off. Found inner peace.")

    # Financial Update
    player.wealth = calculate_future_wealth(player.wealth, income, expenses)
    
    # Happiness Update
    work_life = max(0, 100 - player.stress)
    fin_sec = min(100, player.wealth / 10000)
    career_growth = min(100, player.skills * 2)
    player.happiness = calculate_happiness(work_life, fin_sec, career_growth)
    
    # Random event
    event = trigger_random_event()
    if event:
        player.wealth += event["impact_wealth"]
        player.stress += event["impact_stress"]
        player.happiness += event["impact_happiness"]
        outcome_log.append(f"Random Event: {event['event_name']}!")
        
    # Cap values
    player.stress = min(100, max(0, player.stress))
    player.happiness = min(100, max(0, player.happiness))
    player.skills = min(100, max(0, player.skills))
    
    player.age += 1
    
    return {
        "player": player,
        "logs": outcome_log
    }
