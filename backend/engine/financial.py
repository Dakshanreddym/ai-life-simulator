import random

def calculate_future_wealth(current_wealth: float, income: float, expenses: float) -> float:
    # random investment returns between -5% to +15%
    investment_return_rate = random.uniform(-0.05, 0.15)
    investment_returns = current_wealth * investment_return_rate
    future_wealth = current_wealth + (income - expenses) + investment_returns
    return future_wealth
