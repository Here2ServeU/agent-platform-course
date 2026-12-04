#!/usr/bin/env bash
# Usage: scripts/traffic.sh [base_url] [requests_per_second]
# Sends steady traffic so dashboards and SLO alerts have something to measure (lesson 11).
set -euo pipefail
url="${1:-http://localhost:8080}"
rps="${2:-5}"
echo "Sending ~${rps} req/s to ${url}/api/v1/whereami (Ctrl+C to stop)"
while true; do
  for _ in $(seq 1 "$rps"); do
    curl -s -o /dev/null -w "%{http_code}\n" "${url}/api/v1/whereami" &
  done
  wait
  sleep 1
done | awk '{count[$1]++} NR % 50 == 0 {printf "last 50+: "; for (c in count) printf "%s=%d ", c, count[c]; print ""}'
