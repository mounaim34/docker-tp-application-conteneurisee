from fastapi import FastAPI
from app.database import get_items

app = FastAPI()

@app.get("/status")
def status():
    return {"status": "OK"}

@app.get("/items")
def items():
    return get_items()
