
import json
from main import app

def test_message_payload():
    client = app.test_client()
    resp = client.get("/api/message")
    assert resp.status_code == 200
    payload = resp.get_json()
    assert payload["message"] == "Automate all the things!"
    assert payload["timestamp"] == 1529729125

def test_healthz():
    client = app.test_client()
    resp = client.get("/healthz")
    assert resp.status_code == 200
    payload = resp.get_json()
    assert payload["status"] == "ok"
