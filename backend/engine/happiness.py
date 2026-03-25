def calculate_happiness(work_life_balance: float, financial_security: float, career_growth: float) -> float:
    # Scales: 0 to 100
    happiness = (work_life_balance * 0.4) + (financial_security * 0.3) + (career_growth * 0.3)
    return min(100.0, max(0.0, happiness))
