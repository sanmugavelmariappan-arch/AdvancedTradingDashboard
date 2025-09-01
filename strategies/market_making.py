class MarketMakingStrategy:
    def __init__(self, spread=0.01, max_position=1000):
        self.spread = spread
        self.max_position = max_position
        
    def generate_signals(self, market_data):
        return {"buy_price": 0, "sell_price": 0, "signal": "neutral"}
