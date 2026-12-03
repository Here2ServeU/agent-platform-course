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


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    return Settings(
        service_name=os.getenv("SERVICE_NAME", "harbor-api"),
        version=os.getenv("APP_VERSION", __version__),
        cloud=os.getenv("CLOUD_PROVIDER", "local"),
        region=os.getenv("CLOUD_REGION", "local"),
        cluster=os.getenv("CLUSTER_NAME", "none"),
        log_level=os.getenv("LOG_LEVEL", "INFO").upper(),
    )
