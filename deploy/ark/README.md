# ARK: the crew in each berth

ARK (Agentic Runtime for Kubernetes) runs AI agents as Kubernetes resources.
Agents, models, tools, teams, and queries are YAML, so they get the same
review, GitOps, RBAC, and audit trail as everything else on the platform.

| ARK resource | Harbor metaphor | Plain words |
|---|---|---|
| `Model` | the radio to headquarters | which LLM the tenant may call, and with which key |
| `Agent` | a crew member | a prompt + a model + the tools it may use |
| `MCPServer` | the toolshed | a service that gives agents tools over MCP |
| `Team` | a work crew | several agents that take turns on one task |
| `Query` | a work order | one question sent to an agent or team; the answer lands in its status |

## Where things live

- The ARK controller runs once per cluster in `ark-system` (installed in lesson 09).
- Each tenant's `Model` and `Agent`s come from `deploy/charts/tenant` (`ark.enabled: true`).
- `samples/` holds hand-run examples for recording: a tool server, a team, and a query.

## Platform guardrails (what we enforce, and where)

| Guardrail | Where it is enforced |
|---|---|
| Tenants cannot see each other's agents or secrets | namespace + RBAC (tenant chart) |
| Agents can only call the model endpoint on 443 | `allow-model-egress` NetworkPolicy |
| Model keys never sit in Git | External Secrets → `model-credentials` Secret |
| Agents get read-only tools by default; write tools need a reviewed PR | tool list lives in Git; CODEOWNERS on `tenants/` |
| Cost per tenant is visible | token metrics by tenant label (lesson 11) |

## Version note

ARK custom resource fields change between releases. Before recording lesson 09, install
the release you will teach, then run `kubectl explain agent.spec` (and the same for `model`,
`mcpserver`, `team`, `query`). Update `samples/` and `deploy/charts/tenant/templates/ark.yaml`
to match, and record the pinned version in `docs/adr/0007-ark-runtime.md`.
