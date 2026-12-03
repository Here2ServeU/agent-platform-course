from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_root_welcomes_you() -> None:
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["service"] == "harbor-api"


def test_health_and_ready() -> None:
    assert client.get("/healthz").json() == {"status": "ok"}
    assert client.get("/readyz").json() == {"status": "ready"}


def test_whereami_reports_local_by_default() -> None:
    body = client.get("/api/v1/whereami").json()
    assert body["cloud"] == "local"
    assert set(body) == {"service", "version", "cloud", "region", "cluster"}


def test_metrics_use_route_templates() -> None:
    client.get("/api/v1/whereami")
    text = client.get("/metrics").text
    assert 'route="/api/v1/whereami"' in text
    assert "http_request_duration_seconds" in text


def test_unknown_route_is_404_and_low_cardinality() -> None:
    assert client.get("/does-not-exist/123").status_code == 404
    text = client.get("/metrics").text
    assert "/does-not-exist/123" not in text
