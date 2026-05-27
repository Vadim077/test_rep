from fastapi.testclient import TestClient
from main import app
import storage

client = TestClient(app)

def test_health_check():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "online", "engine": "NVIDIA"}

def test_start_session():
    response = client.post(
        "/api/session/start",
        json={"topic": "At a restaurant", "level": "B1"}
    )
    assert response.status_code == 200
    assert response.json()["status"] == "initialized"
    
    # Check if storage was updated
    assert storage.session_state.topic == "At a restaurant"
    assert storage.session_state.level == "B1"

def test_start_session_invalid_level():
    # Example of validation testing if schemas were strictly enforcing it, 
    # currently it might pass, but it's good practice to show tests.
    response = client.post(
        "/api/session/start",
        json={"topic": "Test"} # Missing level
    )
    assert response.status_code == 422 # Unprocessable Entity (Validation Error)
