Write-Output "Setting up Advanced Trading Dashboard..."

# Create main directories
$dirs = @(
    "backend",
    "backend/routers",
    "backend/services", 
    "backend/models",
    "frontend",
    "frontend/public",
    "frontend/src",
    "frontend/src/components",
    "frontend/src/pages",
    "frontend/src/services",
    "strategies",
    "config",
    "data"
)

foreach ($dir in $dirs) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    Write-Output "Created: $dir"
}

# Create backend files
@"
from fastapi import FastAPI
from routers import strategies

app = FastAPI(title="Advanced Trading Dashboard API")

app.include_router(strategies.router)

@app.get("/")
def home():
    return {"message": "AdvancedTradingDashboard Backend Running"}
"@ | Out-File -FilePath "backend/main.py" -Encoding UTF8 -Force

@"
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
"@ | Out-File -FilePath "backend/routers/strategies.py" -Encoding UTF8 -Force

@"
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
"@ | Out-File -FilePath "backend/models/strategy.py" -Encoding UTF8 -Force

@"
fastapi
uvicorn[standard]
ib_insync
backtrader
vectorbt
pandas-ta
quantstats
psycopg2-binary
redis
pydantic
"@ | Out-File -FilePath "backend/requirements.txt" -Encoding UTF8 -Force

# Create frontend skeleton
@"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Advanced Trading Dashboard</title>
</head>
<body>
    <div id="root"></div>
</body>
</html>
"@ | Out-File -FilePath "frontend/public/index.html" -Encoding UTF8 -Force

@"
import React from "react";
import Navbar from "./components/Navbar";
import Dashboard from "./components/Dashboard";

function App() {
  return (
    <div>
      <Navbar />
      <Dashboard />
    </div>
  );
}

export default App;
"@ | Out-File -FilePath "frontend/src/App.js" -Encoding UTF8 -Force

@"
import React from "react";

function Navbar() {
  return (
    <nav style={{ padding: "10px", background: "#222", color: "white" }}>
      <h2>Advanced Trading Dashboard</h2>
    </nav>
  );
}

export default Navbar;
"@ | Out-File -FilePath "frontend/src/components/Navbar.js" -Encoding UTF8 -Force

@"
import React from "react";
import Plot from "react-plotly.js";

function Chart() {
  return (
    <Plot
      data={[
        {
          x: ["2023-01-01", "2023-01-02"],
          y: [100, 105],
          type: "scatter",
          mode: "lines+markers",
          marker: { color: "blue" },
        },
      ]}
      layout={{ title: "Sample Market Data" }}
    />
  );
}

export default Chart;
"@ | Out-File -FilePath "frontend/src/components/Chart.js" -Encoding UTF8 -Force

@"
{
  "name": "advanced-trading-dashboard-frontend",
  "version": "1.0.0",
  "private": true,
  "dependencies": {
    "react": "^18.0.0",
    "react-dom": "^18.0.0",
    "react-scripts": "5.0.1",
    "plotly.js": "^2.24.1",
    "react-plotly.js": "^2.6.0",
    "axios": "^1.6.7"
  },
  "scripts": {
    "start": "react-scripts start",
    "build": "react-scripts build"
  }
}
"@ | Out-File -FilePath "frontend/package.json" -Encoding UTF8 -Force

# Create sample strategy placeholder
@"
class MarketMakingStrategy:
    def __init__(self, spread=0.01, max_position=1000):
        self.spread = spread
        self.max_position = max_position
        
    def generate_signals(self, market_data):
        return {"buy_price": 0, "sell_price": 0, "signal": "neutral"}
"@ | Out-File -FilePath "strategies/market_making.py" -Encoding UTF8 -Force

# Create config
@"
IBKR_HOST = "127.0.0.1"
IBKR_PORT = 7497
IBKR_CLIENT_ID = 1
DATABASE_URL = "postgresql://user:password@localhost/trading_db"
REDIS_URL = "redis://localhost:6379"
MAX_DAILY_LOSS = 1000
"@ | Out-File -FilePath "config/settings.py" -Encoding UTF8 -Force

# Create data
@"
timestamp,open,high,low,close,volume
2024-01-01 09:30:00,100,101,99.5,101.2,1000
2024-01-01 09:31:00,101.2,102,100.9,101.8,1200
"@ | Out-File -FilePath "data/sample_data.csv" -Encoding UTF8 -Force

Write-Output "Setup completed. Now run:"
Write-Output "git add ."
Write-Output "git commit -m 'Initial project skeleton'"
Write-Output "git push origin main"
Write-Output "To test backend: uvicorn backend.main:app --reload"