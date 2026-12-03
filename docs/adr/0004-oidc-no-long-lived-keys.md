# ADR 0004 — GitHub Actions with OIDC; no long-lived cloud keys

**Status:** Accepted · **Date:** 2026-12-03

## Decision
CI/CD authenticates to AWS, Azure, and Google Cloud through OIDC federation, scoped to a GitHub environment (`aws-dev`, `azure-dev`, `gcp-dev`) that has required reviewers. Deploys run only on manual dispatch.

## Consequences
- \+ There's nothing to leak or rotate. Every deploy is tied to a commit and a reviewer.
- − It takes more setup than pasting a key. Lesson 12 walks through it once per cloud.
