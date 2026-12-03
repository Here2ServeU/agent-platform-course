# Lesson 07 — Harbor on Google Cloud: GKE

**Tag:** `v0.7.0` · **Time:** 30–45 minutes · **Map:** 7 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the Google harbor** (the same harbor, rented from Google).

---

## 1. SEE IT

`"cloud":"gcp"`: one image, three clouds, no code changes.

---

## 2. UNDERSTAND IT

**Concrete.** The third port. Now you can choose a port by price, by location, or by customer, not because your cargo only fits one.

**Picture.**

```
VPC + secondary ranges ─ GKE (Dataplane V2) ─ node pool with its own service account ─ Workload Identity
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the fence | which pods may talk | **Dataplane V2 (NetworkPolicy built in)** |
| the gate badge | pods get Google permissions without keys | **Workload Identity Federation** |
| the dock workers' own badge | nodes get only the rights they need | **least-privilege node service account** |
| the update schedule | Google keeps versions current | **release channel** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-07-start`.

1. Fill in `terraform.tfvars` (project, your IP)
2. `terraform apply` in `infra/envs/gcp-dev`
3. Run the `kubeconfig_command` output
4. Helm install with `values-gke.yaml`
5. Smoke test, then run `make teardown CLOUD=…` on any cloud you're done with

---

## 4. CHECK IT

```
kubectl get nodes   →   nodes `Ready`; whereami says `gcp`
```

Compare with the answer: `git diff lesson-07-start..v0.7.0`

### Stuck?

| You see | Fix |
|---|---|
| `googleapi: Error 403: Kubernetes Engine API has not been used` | `gcloud services enable container.googleapis.com compute.googleapis.com` |
| `gke-gcloud-auth-plugin not found` | `gcloud components install gke-gcloud-auth-plugin` |

---

## 5. REMEMBER IT

**Recall question:** *What's the same on all three clouds, and what's different?*

**On the map:** **the Google harbor** lights up (Google Kubernetes Engine).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.7.0`: Harbor on Google Cloud |
| Block added | the Google harbor / the same harbor, rented from Google / Google Kubernetes Engine |
| Where it lives | harbor #3 · `infra/envs/gcp-dev/`, `values-gke.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars 2) terraform apply in infra/envs/gcp-dev 3) Run the kubeconfig_command output 4) Helm install with values-gke.yaml 5) Smoke test, then run make teardown CLOUD=… on any cloud you're done with |
| Checkpoint | `kubectl get nodes   →   nodes `Ready`; whereami says `gcp`` |
| Stuck? cards | `googleapi: Error 403: Kubernetes Engine API has not been used` · `gke-gcloud-auth-plugin not found` |
| Recall question | What's the same on all three clouds, and what's different? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** The three-cloud montage: `local` → `aws` → `azure` → `gcp`.
- Numbers marked * are practice numbers until measured on your own run.
