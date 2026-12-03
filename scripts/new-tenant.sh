#!/usr/bin/env bash
# Usage: scripts/new-tenant.sh delta [standard|premium]
# Writes tenants/<name>.yaml. Open a pull request; GitOps does the rest.
set -euo pipefail
name="${1:?usage: new-tenant.sh <name> [standard|premium]}"
tier="${2:-standard}"
[[ "$name" =~ ^[a-z][a-z0-9-]{1,30}[a-z0-9]$ ]] || { echo "name must be a lowercase DNS label"; exit 1; }
[[ "$tier" =~ ^(standard|premium)$ ]] || { echo "tier must be standard or premium"; exit 1; }
file="tenants/${name}.yaml"
[[ -e "$file" ]] && { echo "$file already exists"; exit 1; }
cat > "$file" <<YAML
tenant:
  name: ${name}
  displayName: Tenant ${name^}
  tier: ${tier}

access:
  adminGroup: ""      # your identity provider's group ID
  developerGroup: ""
  viewerGroup: ""

ark:
  enabled: false      # turn on once the tenant's model credentials exist
YAML
helm template "$name" deploy/charts/tenant -f "$file" >/dev/null
echo "Created $file and it renders. Next: git switch -c tenant/${name} && git add $file && git commit -m 'feat(tenants): onboard ${name}'"
