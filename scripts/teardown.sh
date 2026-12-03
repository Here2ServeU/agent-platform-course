#!/usr/bin/env bash
# Usage: scripts/teardown.sh aws|azure|gcp
# Destroys the dev cluster for one cloud so it stops costing money.
set -euo pipefail
cloud="${1:-}"
case "$cloud" in
  aws)   dir=infra/envs/aws-dev ;;
  azure) dir=infra/envs/azure-dev ;;
  gcp)   dir=infra/envs/gcp-dev ;;
  *) echo "usage: $0 aws|azure|gcp"; exit 1 ;;
esac
echo "This destroys everything in $dir. Type the cloud name to confirm:"
read -r answer
[[ "$answer" == "$cloud" ]] || { echo "Cancelled."; exit 1; }
terraform -chdir="$dir" destroy -auto-approve
echo "✔ $cloud dev environment destroyed. Check the billing console tomorrow to confirm."
