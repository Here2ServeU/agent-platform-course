# ADR 0002 — Helm for packaging; values files per cloud and per tenant

**Status:** Accepted · **Date:** 2026-12-03

## Decision
Package the API and the tenant as two Helm charts. Cloud differences go in `values-<cloud>.yaml`, and tenant differences go in `tenants/<name>.yaml`, which is validated by `values.schema.json`.

## Why not Kustomize
Kustomize is a fine choice, but the tenant needs logic (a quota per tier, optional RBAC groups, optional ARK resources). Helm templates express that clearly, and Argo CD supports both.

## Consequences
- \+ `helm template` in CI proves every cloud and every tenant renders on every PR.
- − Template syntax is new for beginners. Lesson 03 teaches only `{{ .Values.x }}` and `range`.
