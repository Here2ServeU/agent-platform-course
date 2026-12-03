# ADR 0003 — Terraform with remote state; community modules for EKS, raw resources for AKS and GKE

**Status:** Accepted · **Date:** 2026-12-03

## Decision
- Remote state with locking on every cloud (S3 `use_lockfile`, Azure Blob lease, GCS).
- EKS uses `terraform-aws-modules/vpc` and `/eks`. A raw EKS build is 400+ lines of IAM, which hides the lesson.
- AKS and GKE use provider resources directly, because the resources themselves are short and readable.
- Provider and module versions are pinned with `~>`, and Renovate opens upgrade PRs.

## Consequences
- \+ No click-ops. `plan` is reviewable, and `destroy` is one command.
- − The EKS module's inputs change between major versions. The pin protects recordings, and upgrades are deliberate.
