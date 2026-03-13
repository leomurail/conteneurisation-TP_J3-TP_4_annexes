from fastapi import FastAPI
import os

app = FastAPI()

def get_db_password():
    password_file = os.getenv("POSTGRES_PASSWORD_FILE")
    if password_file and os.path.exists(password_file):
        with open(password_file, 'r') as f:
            return f.read().strip()
    return os.getenv("POSTGRES_PASSWORD", "default")

@app.get("/")
def read_root():
    return {"Hello": "World", "db_password_length": len(get_db_password())}

@app.get("/health")
def health():
    return {"status": "ok"}
