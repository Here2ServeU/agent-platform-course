# ADR 0006 — Argo CD ApplicationSet for tenant onboarding

**Status:** Accepted · **Date:** 2026-12-03

## Decision
Each cluster runs Argo CD. One ApplicationSet with a git-files generator turns every `tenants/*.yaml` into an Application. A tenant is onboarded by merging a PR, and is offboarded by deleting the file (prune).

## Why not Flux
Flux is equally capable. Argo CD's UI makes "the berth appeared" visible on camera, which matters for a recorded course.

## Consequences
- \+ Git is the audit trail. CODEOWNERS on `tenants/` makes every onboarding a reviewed change.
- − Argo CD needs read access to a private repo (a deploy key or GitHub App).
