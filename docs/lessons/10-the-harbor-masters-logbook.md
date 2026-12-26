# Lesson 10: The Harbor Master's Logbook (GitOps)

30–45 minutes* · cloud steps cost money while they run · version `v0.10.0`

> **Core idea:** If it's in the book, it's in the harbor.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** Where does a Query's answer go? *(In the Query's status.)*
Type every command exactly as written, from the course folder.

## The story

The harbor master only changes the harbor by writing it in the logbook first. If someone moves a boat without writing it down, the master moves it back.

**Your station:** number 10 of 12. You keep the logbook.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> [LOGBOOK] -> tower -> seal
```

**Three steps today:**

1. **Write** it in Git
2. **Watch** Argo CD make it real
3. **Change** something by hand, and watch it go back

## See it first

Merge a PR that adds `tenants/delta.yaml`. A minute later, delta's berth exists on every cluster.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The logbook | Git is the source of truth | **GitOps** |
| The harbor master | watches Git and makes the cluster match | **Argo CD** |
| Moving the boat back | undo manual changes | **selfHeal + prune** |

<details>
<summary>More words, for later in this lesson</summary>

- **ApplicationSet git-files generator**: one app per tenant file *(one line per boat)*
</details>

## The picture

```
PR merged to main ──► Argo CD (one per cluster) reads tenants/*.yaml ──► one Application per tenant ──► synced
```

---

## Build it

**Guess first:** you delete a limit by hand. What happens next?

1. Install Argo CD on one cluster
2. Edit `applicationset-tenants.yaml` (your repo URL) and apply it
3. Watch alpha, bravo, and charlie appear as Applications
4. Delete a quota by hand and watch Argo CD put it back
5. Merge the delta PR and watch it roll out, then repeat on a second cloud

---

## Break it, then fix it

Move a boat without writing it down. Delete alpha's quota by hand, on your practice tenant only:

```bash
kubectl -n tenant-alpha get resourcequota
kubectl -n tenant-alpha delete resourcequota --all
kubectl -n tenant-alpha get resourcequota
```

Run the last line again until it's back. **You should see** the quota return by itself. Argo CD read the book, saw the
difference, and fixed it.

## Lab

**Your job:** add a tenant with a pull request.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Install Argo CD on one cluster
- [ ] Edit `applicationset-tenants.yaml` (your repo URL) and apply it
- [ ] Watch alpha, bravo, and charlie appear as Applications
- [ ] Delete a quota by hand and watch Argo CD put it back
- [ ] Merge the delta PR and watch it roll out, then repeat on a second cloud

## Checkpoint

```bash
argocd app list
```

**You should see** tenant-alpha, tenant-bravo, tenant-charlie, tenant-delta: Synced, Healthy.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `repository not accessible` | Argo CD can't open your private repo | The repo is private. Add a read-only deploy key or GitHub App in Argo CD. |
| App shows `OutOfSync` forever | Something changes the app after Argo CD sets it | A field changes after apply. Add it to `ignoreDifferences`, or fix the drift at its source. |

## Self-check

1. Why is a pull request safer than `kubectl apply`?
2. What does Argo CD do when the harbor doesn't match the book?

<details><summary>Answers</summary>

1. Someone checks it first, there's a record, and you can undo it.
2. It changes the harbor back.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "I write it in Git first because..."

## Your win

**One merge adds a tenant to every harbor.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Did you use a cloud?** Run `make teardown CLOUD=aws` (or `azure`, or `gcp`), so it stops charging you.

Go to **[Lesson 11: The Control Tower (Metrics, SLOs and Cost)](11-the-control-tower.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
