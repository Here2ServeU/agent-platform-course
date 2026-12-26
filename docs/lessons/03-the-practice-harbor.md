# Lesson 3: The Practice Harbor (kind and Helm)

30–45 minutes* · free, on your own computer · version `v0.3.0`

> **Core idea:** Practice on a free harbor first.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What three checks does `make check` run? *(Lint, types and tests.)*
Type every command exactly as written, from the course folder.

## The story

Pilots train in a simulator before they fly a real plane. kind is the simulator: real Kubernetes, zero cloud bill.

**Your station:** number 3 of 12. You build a harbor on your laptop.

```text
pack -> check -> [PRACTICE] -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Start** a small Kubernetes on your laptop
2. **Install** the app with one recipe
3. **Delete** a copy, and watch it come back

## See it first

`make kind-up deploy-local`, then `kubectl get pods` shows two Harbor API pods running on a real Kubernetes cluster.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The harbor | machines that run containers for you | **Kubernetes cluster** |
| A berth with two cranes | two copies of the app | **Deployment, replicas: 2** |
| The recipe card | one package, many settings | **Helm chart + values files** |

<details>
<summary>More words, for later in this lesson</summary>

- **Service**: one stable address *(the harbor's phone number)*
</details>

## The picture

```
Helm chart (one recipe) + values-kind.yaml (local settings) ──► Deployment · Service · HPA · PDB · NetworkPolicy
```

---

## Build it

**Guess first:** you delete one of two copies. How many will be running in a minute?

1. `make kind-up` (three nodes in Docker)
2. `make deploy-local`
3. `kubectl get pods,svc`
4. `kubectl port-forward svc/harbor-api 8080:80` then `./scripts/smoke.sh`
5. Delete a pod and watch Kubernetes replace it

---

## Break it, then fix it

Delete a running copy. First, get its name:

```bash
kubectl get pods
kubectl delete pod PASTE-ONE-NAME-HERE
kubectl get pods
```

**You should see** two copies again, and one of them is only seconds old. You didn't fix it. Kubernetes did, because the recipe
asks for 2.

## Lab

**Your job:** sail the practice harbor from start to finish.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] `make kind-up` (three nodes in Docker)
- [ ] `make deploy-local`
- [ ] `kubectl get pods,svc`
- [ ] `kubectl port-forward svc/harbor-api 8080:80` then `./scripts/smoke.sh`
- [ ] Delete a pod and watch Kubernetes replace it

## Checkpoint

```bash
make chart-lint chart-render
```

**You should see** every line ends in `ok`.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `ErrImageNeverPull` | The box isn't inside the practice harbor | The image isn't inside kind yet. Run `make kind-load`. |
| `kind: command not found` | The tool isn't installed, or this terminal is old | Install kind (see `scripts/check-prereqs.sh`) and open a new terminal. |

## Self-check

1. What brought your deleted copy back?
2. Why use a chart and small settings files?

<details><summary>Answers</summary>

1. The Deployment. The chart asks for 2 copies, and Kubernetes keeps that promise.
2. One recipe works for every harbor. Only the settings change.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "I practice on kind first because..."

## Your win

**You run real Kubernetes, for free.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

Go to **[Lesson 4: The Blueprint Office (Terraform)](04-the-blueprint-office.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
