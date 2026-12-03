# Lesson 08 — The berths: many tenants, one platform (recap 2)

**Tag:** `v0.8.0` · **Time:** 30–45 minutes · **Map:** 8 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the berths** (each customer gets their own fenced space).

---

## 1. SEE IT

Three tenants (alpha, bravo, charlie) on one cluster. A pod in alpha tries to reach bravo and is blocked.

---

## 2. UNDERSTAND IT

**Concrete.** A marina rents slips to many boat owners. Each slip has a fence, a size limit, and a key that only fits that slip.

**Picture.**

```
tenants/alpha.yaml ──► tenant chart ──► namespace · quota · limits · RoleBindings · default-deny · agents service account
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the slip | one tenant's private space | **namespace `tenant-<name>`** |
| the size limit | how much CPU and memory they may use | **ResourceQuota + LimitRange** |
| the key | who may change what | **RoleBinding to admin/edit/view groups** |
| the fence | no traffic in or out unless allowed | **default-deny NetworkPolicy** |
| the house rules | no root, no privileged pods | **Pod Security Admission: restricted** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-08-start`.

1. `make chart-render` and read the output for `tenants/alpha.yaml`
2. `helm install alpha deploy/charts/tenant -f tenants/alpha.yaml` (repeat for bravo and charlie)
3. Run a test pod in alpha and try to reach a pod in bravo (blocked)
4. Try to run a root pod in alpha (rejected)
5. `make tenant NAME=delta`, then open a PR. RECAP: name every block on the map

---

## 4. CHECK IT

```
kubectl get ns -l app.kubernetes.io/part-of=agent-platform   →   3 tenant namespaces
```

Compare with the answer: `git diff lesson-08-start..v0.8.0`

### Stuck?

| You see | Fix |
|---|---|
| A cross-tenant call still works on kind | kind's default CNI doesn't enforce NetworkPolicy. Install Calico or Cilium on kind, or test on a cloud cluster. |
| `values don't meet the specifications of the schema` | Your tenant name has capitals or symbols. Use lowercase letters, numbers, and dashes. |

---

## 5. REMEMBER IT

**Recall question:** *Name the five things every tenant gets, and the one file that asks for them.*

**On the map:** **the berths** lights up (tenant namespace: quota, limits, RBAC, NetworkPolicy, identity).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.8.0`: The berths |
| Block added | the berths / each customer gets their own fenced space / tenant namespace: quota, limits, RBAC, NetworkPolicy, identity |
| Where it lives | the berths · `deploy/charts/tenant/`, `tenants/` |
| You-do checklist | 1) make chart-render and read the output for tenants/alpha.yaml 2) helm install alpha deploy/charts/tenant -f tenants/alpha.yaml 3) Run a test pod in alpha and try to reach a pod in bravo 4) Try to run a root pod in alpha 5) make tenant NAME=delta, then open a PR. RECAP: name every block on the map |
| Checkpoint | `kubectl get ns -l app.kubernetes.io/part-of=agent-platform   →   3 tenant namespaces` |
| Stuck? cards | A cross-tenant call still works on kind · `values don't meet the specifications of the schema` |
| Recall question | Name the five things every tenant gets, and the one file that asks for them. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** `curl` from alpha to bravo times out, while alpha to alpha works.
- Numbers marked * are practice numbers until measured on your own run.
