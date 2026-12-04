from dataclasses import replace

import pytest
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


def test_chaos_switch_fails_requests_when_on(monkeypatch: pytest.MonkeyPatch) -> None:
    from app import main

    monkeypatch.setattr(main, "settings", replace(main.settings, chaos_error_rate=1.0))
    assert client.get("/api/v1/whereami").status_code == 500
    assert client.get("/healthz").status_code == 200  # probes stay healthy


def test_rate_is_clamped() -> None:
    from app.config import _rate

    assert _rate("2") == 1.0
    assert _rate("-1") == 0.0
    assert _rate("oops") == 0.0
    assert _rate("0.25") == 0.25
