# ADR 0007 — ARK as the agent runtime, one model and crew per tenant

**Status:** Accepted, pending the version pin · **Date:** 2026-12-03

## Context
Tenants want AI agents. Running agents as ad-hoc services per tenant gives no shared review, RBAC, or audit. ARK (Agentic Runtime for Kubernetes) models agents, models, tools, teams, and queries as Kubernetes custom resources.

## Decision
- The ARK controller is installed once per cluster in `ark-system`.
- Every tenant gets its own `Model` (with its own key from External Secrets) and its own `Agent`s, in its own namespace, via the tenant chart.
- Agents get read-only tools by default. Adding a tool is a reviewed PR to `tenants/`.
- Egress from tenant namespaces is HTTPS only, to approved model endpoints.

## Version pin
`[PLACEHOLDER: ARK release used for recording, e.g. vX.Y.Z]`. Before lesson 09, run `kubectl explain` on each CRD and update `deploy/charts/tenant/templates/ark.yaml` and `deploy/ark/samples/` to match.

## Consequences
- \+ Agents get the same isolation, GitOps, and audit as every other workload.
- − ARK's API is `v1alpha1` and may change. The pin and the `explain` check protect the recordings.
