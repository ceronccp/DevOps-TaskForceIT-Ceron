from fastapi import FastAPI
from prometheus_fastapi_instrumentator import Instrumentator

app = FastAPI(
    title="DevOps-TaskForceIT-Ceron",
    description="Cloud-Native IT Automation Platform",
    version="1.0.0"
)

Instrumentator().instrument(app).expose(app)


@app.get("/")
def root():
    return {
        "project": "DevOps-TaskForceIT-Ceron",
        "status": "running"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }