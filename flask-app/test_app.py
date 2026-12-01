from app import app


def test_health():
    r = app.test_client().get("/health")
    assert r.status_code == 200
    assert r.data.strip() == b"ok"


def test_index():
    r = app.test_client().get("/")
    assert r.status_code == 200
    assert b"message" in r.data
