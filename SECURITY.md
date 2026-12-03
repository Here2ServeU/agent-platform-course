# Security policy

## Reporting a vulnerability
Please **don't** open a public issue. Email **revnaweji@gmail.com** with the subject "SECURITY: agent-platform-course", a description, and the steps to reproduce. You'll get an acknowledgement within 3 business days.

## What this repo does by default
- No secrets in Git: `.gitignore` blocks `.env`, `*.tfvars`, and `backend.hcl`; gitleaks runs in pre-commit and CI
- CI and deploys use OIDC to every cloud, with no long-lived keys
- Pinned dependencies with Renovate; Trivy (code, IaC, image) and CodeQL; an SBOM; keyless-signed release images
- Containers run as non-root with a read-only root filesystem and all capabilities dropped
- Tenants are isolated by namespace, RBAC, default-deny NetworkPolicy, and Pod Security `restricted`
- Model keys come from a secret store (External Secrets), never from Git, and prompts are redacted in telemetry

## Data
This repo contains only synthetic data and IDs. Never commit real customer data, employer code, or client names.
