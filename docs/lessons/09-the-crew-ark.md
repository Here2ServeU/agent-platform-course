# Lesson 9: The Crew (AI Agents with ARK)

30–45 minutes* · cloud steps cost money while they run · version `v0.9.0`

> **Core idea:** An agent is a prompt, a model and tools, inside a fence.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What does every tenant get? *(A space, a limit, keys, a fence, and an identity.)*
Type every command exactly as written, from the course folder.

## The story

Each slip hires its own crew. The crew uses the radio the marina approved and the tools in their own shed. They can't board another owner's boat.

**Your station:** number 9 of 12. You hire the crew.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> [CREW] -> logbook -> tower -> seal
```

**Three steps today:**

1. **Give** alpha a model and a key
2. **Hire** an agent
3. **Send** a work order, and read the answer

## See it first

`kubectl apply -f deploy/ark/samples/query.yaml`, then the agent's answer appears in the Query's status.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The radio | which LLM, with which key | **ARK `Model` + secret from External Secrets** |
| A crew member | a prompt, a model, and tools | **ARK `Agent`** |
| A work order | one question, one answer | **ARK `Query`** |

<details>
<summary>More words, for later in this lesson</summary>

- **ARK `MCPServer`**: tools served over MCP *(the toolshed)*
- **ARK `Team`**: agents taking turns *(a work crew)*
</details>

## The picture

```
Query (work order) ──► Agent (prompt + model + tools) ──► Model (approved LLM) · MCPServer (tools) ──► answer in status
```

---

## Build it

**Guess first:** alpha has a model key. Can bravo's agent use it?

1. Install the ARK release you pinned in ADR 0007 (`kubectl explain agent.spec` to confirm the fields)
2. Create the `model-credentials` secret in `tenant-alpha` by hand (never in Git). Then show the real-world way: `deploy/external-secrets/README.md`, including the guardrail that stops alpha reading bravo's key
3. Set `ark.enabled: true` for alpha and upgrade the release
4. Apply `samples/query.yaml` and read the answer
5. Show that alpha's agent can't use bravo's model or secret

---

## Break it, then fix it

Send a work order to someone who doesn't exist. Copy `deploy/ark/samples/query.yaml`, give the Query a new name, change the agent it
asks for to `nobody`, and apply your copy. Then look:

```bash
kubectl -n tenant-alpha get queries
```

Nobody is there to do the work, so no answer comes. **When an agent is quiet, read the Query's status first.** Delete your copy
when you're done.

## Lab

**Your job:** give alpha its first helper, and prove it stays in its own berth.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Install the ARK release you pinned in ADR 0007 (`kubectl explain agent.spec` to confirm the fields)
- [ ] Create the `model-credentials` secret in `tenant-alpha` by hand (never in Git). Then show the real-world way: `deploy/external-secrets/README.md`, including the guardrail that stops alpha reading bravo's key
- [ ] Set `ark.enabled: true` for alpha and upgrade the release
- [ ] Apply `samples/query.yaml` and read the answer
- [ ] Show that alpha's agent can't use bravo's model or secret

## Checkpoint

```bash
kubectl -n tenant-alpha get agents,models,queries
```

**You should see** `helper`, `default`, `hello-harbor` (status: done).

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `no matches for kind "Agent"` | The cluster hasn't learned the word "Agent" yet | The ARK CRDs aren't installed yet. Install ARK first, then the tenant. |
| The Query hangs, then errors | The agent can't reach its model, or the key is wrong | The model egress is blocked or the key is wrong. Check `allow-model-egress` and the secret's key name. |

## Self-check

1. Which one is the work order, and where does its answer go?
2. Why must the key never go in Git?

<details><summary>Answers</summary>

1. The Query. Its answer goes in the Query's status.
2. Anyone who can read the repo could use it, and you'd pay.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "An AI agent needs a fence because..."

## Your win

**Each tenant has its own AI helper, in its own berth.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Did you use a cloud?** Run `make teardown CLOUD=aws` (or `azure`, or `gcp`), so it stops charging you.

Go to **[Lesson 10: The Harbor Master's Logbook (GitOps)](10-the-harbor-masters-logbook.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
