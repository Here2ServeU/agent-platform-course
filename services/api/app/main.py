"""The Harbor API.

The same container runs on a laptop, on EKS, on AKS, and on GKE.
Only the environment variables change, so the app can tell you where it lives.
"""

from __future__ import annotations

import logging
import random
import time
from collections.abc import Awaitable, Callable

from fastapi import FastAPI, HTTPException, Request, Response
from prometheus_client import CONTENT_TYPE_LATEST, Counter, Histogram, generate_latest

from app.config import get_settings
from app.log_config import configure_logging

settings = get_settings()
configure_logging(settings.log_level)
log = logging.getLogger("harbor-api")

REQUESTS = Counter(
    "http_requests_total",
    "HTTP requests by route, method, and status code.",
    ["route", "method", "status"],
)
LATENCY = Histogram(
    "http_request_duration_seconds",
    "HTTP request latency by route.",
    ["route"],
)

app = FastAPI(title="Harbor API", version=settings.version)


def _route_label(request: Request) -> str:
    # Use the route template (/api/v1/whereami), never the raw path,
    # so metrics stay low-cardinality.
    route = request.scope.get("route")
    path = getattr(route, "path", None)
    return path if isinstance(path, str) else "unmatched"


@app.middleware("http")
async def observe(
    request: Request, call_next: Callable[[Request], Awaitable[Response]]
) -> Response:
    start = time.perf_counter()
    status = 500
    try:
        response = await call_next(request)
        status = response.status_code
        return response
    finally:
        route = _route_label(request)
        elapsed = time.perf_counter() - start
        REQUESTS.labels(route=route, method=request.method, status=str(status)).inc()
        LATENCY.labels(route=route).observe(elapsed)
        if route not in {"/healthz", "/readyz", "/metrics"}:
            log.info(
                "request",
                extra={
                    "fields": {
                        "route": route,
                        "method": request.method,
                        "status": status,
                        "duration_ms": round(elapsed * 1000, 2),
                    }
                },
            )


@app.get("/")
def root() -> dict[str, str]:
    return {"service": settings.service_name, "message": "Welcome to the harbor."}


@app.get("/healthz")
def healthz() -> dict[str, str]:
    """Liveness: the process is up."""
    return {"status": "ok"}


@app.get("/readyz")
def readyz() -> dict[str, str]:
    """Readiness: the app can take traffic."""
    return {"status": "ready"}


@app.get("/api/v1/whereami")
def whereami() -> dict[str, str]:
    """The course's proof moment: the same code reports which cloud it runs on."""
    # Lesson 11 breaks the API on purpose by setting CHAOS_ERROR_RATE (0 = off).
    if settings.chaos_error_rate and random.random() < settings.chaos_error_rate:  # noqa: S311
        raise HTTPException(status_code=500, detail="injected failure (CHAOS_ERROR_RATE)")
    return {
        "service": settings.service_name,
        "version": settings.version,
        "cloud": settings.cloud,
        "region": settings.region,
        "cluster": settings.cluster,
    }


@app.get("/metrics")
def metrics() -> Response:
    return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)
