from fastapi import FastAPI

app = FastAPI(title="THREXIA - Application bancaire simulée")


@app.get("/health")
def health():
    return {"status": "ok"}
