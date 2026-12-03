#!/usr/bin/env bash
# Usage: scripts/smoke.sh [base_url]   Checks the API answers and says where it runs.
set -euo pipefail
url="${1:-http://localhost:8080}"
curl -fsS "$url/healthz" >/dev/null && echo "✔ healthz"
curl -fsS "$url/readyz"  >/dev/null && echo "✔ readyz"
curl -fsS "$url/api/v1/whereami"; echo
