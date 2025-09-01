from pydantic import BaseModel
from typing import Optional

class StrategyParams(BaseModel):
    name: str
    risk: float = 0.01
    capital: float = 10000
    symbol: str = "AAPL"
    timeframe: str = "1m"
    atr_length: Optional[int] = 14
    vwap_session: Optional[str] = "RTH"
    stop_loss: Optional[float] = 0.02
