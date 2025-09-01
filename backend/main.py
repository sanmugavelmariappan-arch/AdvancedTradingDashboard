from fastapi import FastAPI
from routers import strategies

app = FastAPI(title="Advanced Trading Dashboard API")

app.include_router(strategies.router)

@app.get("/")
def home():
    return {"message": "AdvancedTradingDashboard Backend Running"}
