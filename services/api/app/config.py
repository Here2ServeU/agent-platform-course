"""Settings come from environment variables. No secrets live in code."""

from __future__ import annotations

import os
from dataclasses import dataclass
from functools import lru_cache

from app import __version__


@dataclass(frozen=True)
class Settings:
    service_name: str
    version: str
    cloud: str
    region: str
    cluster: str
    log_level: str
    chaos_error_rate: float


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    return Settings(
        service_name=os.getenv("SERVICE_NAME", "harbor-api"),
        version=os.getenv("APP_VERSION", __version__),
        cloud=os.getenv("CLOUD_PROVIDER", "local"),
        region=os.getenv("CLOUD_REGION", "local"),
        cluster=os.getenv("CLUSTER_NAME", "none"),
        log_level=os.getenv("LOG_LEVEL", "INFO").upper(),
        chaos_error_rate=_rate(os.getenv("CHAOS_ERROR_RATE", "0")),
    )


def _rate(raw: str) -> float:
    """Share of whereami requests that fail on purpose (lesson 11). Clamped to 0..1."""
    try:
        value = float(raw)
    except ValueError:
        return 0.0
    return min(max(value, 0.0), 1.0)
