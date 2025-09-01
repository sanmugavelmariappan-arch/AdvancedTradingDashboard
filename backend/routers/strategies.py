from fastapi import APIRouter
from models.strategy import StrategyParams

router = APIRouter(prefix="/strategies", tags=["Strategies"])

@router.post("/run")
def run_strategy(params: StrategyParams):
    return {
        "strategy": params.name,
        "status": "running",
        "params": params.dict()
    }

@router.get("/list")
def list_strategies():
    return {
        "strategies": [
            "Market Making",
            "Trend Following", 
            "ICT SMC",
            "VWAP Volume Profile",
            "Orderflow Footprint",
            "Momentum ATR BIAS",
            "Quantitative Models"
        ]
    }
