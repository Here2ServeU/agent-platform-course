#!/usr/bin/env bash
# Prints a green check or a red cross for every tool the course uses.
set -uo pipefail
need=(git docker python3 make kubectl helm kind terraform)
cloud=(aws az kubelogin gcloud)
ok=0
check() { if command -v "$1" >/dev/null 2>&1; then printf "  \e[32m✔\e[0m %s\n" "$1"; else printf "  \e[31m✘\e[0m %s (%s)\n" "$1" "$2"; ok=1; fi; }
echo "Core tools (lessons 1-4):"
for t in "${need[@]}"; do check "$t" "needed"; done
echo "Cloud CLIs (only the cloud you are on, lessons 5-7):"
for t in "${cloud[@]}"; do check "$t" "optional"; done
exit $ok
