"""Runs against a live service: `make up`, then `make test-integration`.

Set BASE_URL to point at a cluster instead, e.g. after `kubectl port-forward`.
"""

import json
import os
import urllib.request

import pytest

BASE_URL = os.getenv("BASE_URL")

pytestmark = pytest.mark.skipif(not BASE_URL, reason="BASE_URL not set; service not running")


def _get(path: str) -> dict[str, str]:
    with urllib.request.urlopen(f"{BASE_URL}{path}", timeout=5) as resp:
        assert resp.status == 200
        data: dict[str, str] = json.loads(resp.read())
        return data


def test_live_health() -> None:
    assert _get("/healthz")["status"] == "ok"


def test_live_whereami() -> None:
    assert _get("/api/v1/whereami")["service"] == "harbor-api"
