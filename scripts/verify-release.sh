#!/usr/bin/env bash
# Usage: scripts/verify-release.sh OWNER/REPO v1.0.0
# Proves an image was built and signed by this repo's release workflow (lesson 12).
set -euo pipefail
repo="${1:?usage: verify-release.sh OWNER/REPO TAG}"
tag="${2:?usage: verify-release.sh OWNER/REPO TAG}"
image="ghcr.io/${repo,,}/harbor-api:${tag}"
echo "Verifying ${image}"
cosign verify "${image}" \
  --certificate-identity "https://github.com/${repo}/.github/workflows/release.yml@refs/tags/${tag}" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com > /dev/null
echo "✔ Verified OK: built and signed by ${repo}'s release workflow for ${tag}"
