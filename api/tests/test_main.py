from fastapi.testclient import TestClient
from todo_app.main import app

client = TestClient(app)

def test_read_main():
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert data["Hello"] == "World"
    assert "db_password_length" in data
