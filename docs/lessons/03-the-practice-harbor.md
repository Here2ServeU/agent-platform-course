# Lesson 03 — The practice harbor: Kubernetes on your laptop with kind and Helm

**Tag:** `v0.3.0` · **Time:** 30–45 minutes · **Map:** 3 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the practice harbor** (a free harbor that runs on your laptop).

---

## 1. SEE IT

`make kind-up deploy-local`, then `kubectl get pods` shows two Harbor API pods running on a real Kubernetes cluster.

---

## 2. UNDERSTAND IT

**Concrete.** Pilots train in a simulator before they fly a real plane. kind is the simulator: real Kubernetes, zero cloud bill.

**Picture.**

```
Helm chart (one recipe) + values-kind.yaml (local settings) ──► Deployment · Service · HPA · PDB · NetworkPolicy
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the harbor | machines that run containers for you | **Kubernetes cluster** |
| a berth with two cranes | two copies of the app | **Deployment, replicas: 2** |
| the harbor's phone number | one stable address | **Service** |
| the recipe card | one package, many settings | **Helm chart + values files** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-03-start`.

1. `make kind-up` (three nodes in Docker)
2. `make deploy-local`
3. `kubectl get pods,svc`
4. `kubectl port-forward svc/harbor-api 8080:80` then `./scripts/smoke.sh`
5. Delete a pod and watch Kubernetes replace it

---

## 4. CHECK IT

```
make chart-lint chart-render   →   every line ends in `ok`
```

Compare with the answer: `git diff lesson-03-start..v0.3.0`

### Stuck?

| You see | Fix |
|---|---|
| `ErrImageNeverPull` | The image isn't inside kind yet. Run `make kind-load`. |
| `kind: command not found` | Install kind (see `scripts/check-prereqs.sh`) and open a new terminal. |

---

## 5. REMEMBER IT

**Recall question:** *What brought your deleted pod back, and which file asked for it?*

**On the map:** **the practice harbor** lights up (kind cluster + Helm chart).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.3.0`: The practice harbor |
| Block added | the practice harbor / a free harbor that runs on your laptop / kind cluster + Helm chart |
| Where it lives | the training dock · `deploy/kind/`, `deploy/charts/harbor-api/` |
| You-do checklist | 1) make kind-up 2) make deploy-local 3) kubectl get pods,svc 4) kubectl port-forward svc/harbor-api 8080:80 then ./scripts/smoke.sh 5) Delete a pod and watch Kubernetes replace it |
| Checkpoint | `make chart-lint chart-render   →   every line ends in `ok`` |
| Stuck? cards | `ErrImageNeverPull` · `kind: command not found` |
| Recall question | What brought your deleted pod back, and which file asked for it? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** `kubectl delete pod …`, then a new pod appears within seconds.
- Numbers marked * are practice numbers until measured on your own run.
