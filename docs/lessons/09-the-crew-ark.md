# Lesson 09 — The crew: AI agents per tenant with ARK

**Tag:** `v0.9.0` · **Time:** 30–45 minutes · **Map:** 9 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the crew** (each tenant gets its own AI helpers).

---

## 1. SEE IT

`kubectl apply -f deploy/ark/samples/query.yaml`, then the agent's answer appears in the Query's status.

---

## 2. UNDERSTAND IT

**Concrete.** Each slip hires its own crew. The crew uses the radio the marina approved and the tools in their own shed. They can't board another owner's boat.

**Picture.**

```
Query (work order) ──► Agent (prompt + model + tools) ──► Model (approved LLM) · MCPServer (tools) ──► answer in status
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the radio | which LLM, with which key | **ARK `Model` + secret from External Secrets** |
| a crew member | a prompt, a model, and tools | **ARK `Agent`** |
| the toolshed | tools served over MCP | **ARK `MCPServer`** |
| a work crew | agents taking turns | **ARK `Team`** |
| a work order | one question, one answer | **ARK `Query`** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-09-start`.

1. Install the ARK release you pinned in ADR 0007 (`kubectl explain agent.spec` to confirm the fields)
2. Create the `model-credentials` secret in `tenant-alpha` by hand (never in Git). Then show the real-world way: `deploy/external-secrets/README.md`, including the guardrail that stops alpha reading bravo's key
3. Set `ark.enabled: true` for alpha and upgrade the release
4. Apply `samples/query.yaml` and read the answer
5. Show that alpha's agent can't use bravo's model or secret

---

## 4. CHECK IT

```
kubectl -n tenant-alpha get agents,models,queries   →   `helper`, `default`, `hello-harbor` (status: done)
```

Compare with the answer: `git diff lesson-09-start..v0.9.0`

### Stuck?

| You see | Fix |
|---|---|
| `no matches for kind "Agent"` | The ARK CRDs aren't installed yet. Install ARK first, then the tenant. |
| The Query hangs, then errors | The model egress is blocked or the key is wrong. Check `allow-model-egress` and the secret's key name. |

---

## 5. REMEMBER IT

**Recall question:** *Which ARK resource is the work order, and where does its answer appear?*

**On the map:** **the crew** lights up (ARK: Model, Agent, MCPServer, Team, Query).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.9.0`: The crew |
| Block added | the crew / each tenant gets its own AI helpers / ARK: Model, Agent, MCPServer, Team, Query |
| Where it lives | inside each berth · `deploy/ark/`, `deploy/charts/tenant/templates/ark.yaml` |
| You-do checklist | 1) Install the ARK release you pinned in ADR 0007 2) Create the model-credentials secret in tenant-alpha by hand 3) Set ark.enabled: true for alpha and upgrade the release 4) Apply samples/query.yaml and read the answer 5) Show that alpha's agent can't use bravo's model or secret |
| Checkpoint | `kubectl -n tenant-alpha get agents,models,queries   →   `helper`, `default`, `hello-harbor` (status: done)` |
| Stuck? cards | `no matches for kind "Agent"` · The Query hangs, then errors |
| Recall question | Which ARK resource is the work order, and where does its answer appear? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Type a question as YAML, apply it, and the answer appears. Then show the same thing on a second cloud.
- Numbers marked * are practice numbers until measured on your own run.
