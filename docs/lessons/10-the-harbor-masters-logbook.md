# Lesson 10 — The harbor master's logbook: GitOps for tenants on three clusters

**Tag:** `v0.10.0` · **Time:** 30–45 minutes · **Map:** 10 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the harbor master's logbook** (what's written in the book is what's in the harbor).

---

## 1. SEE IT

Merge a PR that adds `tenants/delta.yaml`. A minute later, delta's berth exists on every cluster.

---

## 2. UNDERSTAND IT

**Concrete.** The harbor master only changes the harbor by writing it in the logbook first. If someone moves a boat without writing it down, the master moves it back.

**Picture.**

```
PR merged to main ──► Argo CD (one per cluster) reads tenants/*.yaml ──► one Application per tenant ──► synced
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the logbook | Git is the source of truth | **GitOps** |
| the harbor master | watches Git and makes the cluster match | **Argo CD** |
| one line per boat | one app per tenant file | **ApplicationSet git-files generator** |
| moving the boat back | undo manual changes | **selfHeal + prune** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-10-start`.

1. Install Argo CD on one cluster
2. Edit `applicationset-tenants.yaml` (your repo URL) and apply it
3. Watch alpha, bravo, and charlie appear as Applications
4. Delete a quota by hand and watch Argo CD put it back
5. Merge the delta PR and watch it roll out, then repeat on a second cloud

---

## 4. CHECK IT

```
argocd app list   →   tenant-alpha, tenant-bravo, tenant-charlie, tenant-delta: Synced, Healthy
```

Compare with the answer: `git diff lesson-10-start..v0.10.0`

### Stuck?

| You see | Fix |
|---|---|
| `repository not accessible` | The repo is private. Add a read-only deploy key or GitHub App in Argo CD. |
| App shows `OutOfSync` forever | A field changes after apply. Add it to `ignoreDifferences`, or fix the drift at its source. |

---

## 5. REMEMBER IT

**Recall question:** *Why is a pull request safer than `kubectl apply` for onboarding a tenant?*

**On the map:** **the harbor master's logbook** lights up (Argo CD ApplicationSet).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.10.0`: The harbor master's logbook |
| Block added | the harbor master's logbook / what's written in the book is what's in the harbor / Argo CD ApplicationSet |
| Where it lives | the harbor master's office · `deploy/gitops/` |
| You-do checklist | 1) Install Argo CD on one cluster 2) Edit applicationset-tenants.yaml 3) Watch alpha, bravo, and charlie appear as Applications 4) Delete a quota by hand and watch Argo CD put it back 5) Merge the delta PR and watch it roll out, then repeat on a second cloud |
| Checkpoint | `argocd app list   →   tenant-alpha, tenant-bravo, tenant-charlie, tenant-delta: Synced, Healthy` |
| Stuck? cards | `repository not accessible` · App shows `OutOfSync` forever |
| Recall question | Why is a pull request safer than `kubectl apply` for onboarding a tenant? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Merge button pressed, then a new tenant appears on three clouds.
- Numbers marked * are practice numbers until measured on your own run.
