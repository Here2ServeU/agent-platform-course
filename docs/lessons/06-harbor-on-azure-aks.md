# Lesson 06 — Harbor on Azure: AKS

**Tag:** `v0.6.0` · **Time:** 30–45 minutes · **Map:** 6 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the Azure harbor** (the same harbor, rented from Azure).

---

## 1. SEE IT

The same `whereami` call returns `"cloud":"azure"`.

---

## 2. UNDERSTAND IT

**Concrete.** A second port in another country. The cranes look a little different, but your containers fit exactly the same.

**Picture.**

```
resource group ─ AKS (Entra ID login, Azure RBAC) ─ CNI Overlay + Cilium ─ Workload ID ─ Log Analytics
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the ID desk | people log in with company accounts | **Entra ID + Azure RBAC, local accounts off** |
| the fence | which pods may talk | **Cilium NetworkPolicy** |
| the gate badge | pods get Azure permissions without keys | **Workload Identity** |
| the weekly maintenance window | upgrades happen at a quiet time | **auto-upgrade channel + maintenance window** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-06-start`.

1. Fill in `terraform.tfvars` (subscription, your admin group, your IP)
2. `terraform apply` in `infra/envs/azure-dev`
3. `az aks get-credentials …` then `kubelogin convert-kubeconfig -l azurecli`
4. Helm install with `values-aks.yaml`
5. Smoke test, then compare the EKS and AKS Terraform side by side

---

## 4. CHECK IT

```
kubectl get nodes   →   nodes `Ready`; whereami says `azure`
```

Compare with the answer: `git diff lesson-06-start..v0.6.0`

### Stuck?

| You see | Fix |
|---|---|
| `kubelogin is not installed` | `az aks install-cli`, then open a new terminal. |
| `Forbidden` with your own account | Your user needs to be in `admin_group_object_ids`, or hold an Azure Kubernetes RBAC role on the cluster. |

---

## 5. REMEMBER IT

**Recall question:** *Name two things AKS gives you that you had to add yourself on EKS, and one that went the other way.*

**On the map:** **the Azure harbor** lights up (Azure Kubernetes Service).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.6.0`: Harbor on Azure |
| Block added | the Azure harbor / the same harbor, rented from Azure / Azure Kubernetes Service |
| Where it lives | harbor #2 · `infra/envs/azure-dev/`, `values-aks.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars 2) terraform apply in infra/envs/azure-dev 3) az aks get-credentials … then kubelogin convert-kubeconfig -l azurecli 4) Helm install with values-aks.yaml 5) Smoke test, then compare the EKS and AKS Terraform side by side |
| Checkpoint | `kubectl get nodes   →   nodes `Ready`; whereami says `azure`` |
| Stuck? cards | `kubelogin is not installed` · `Forbidden` with your own account |
| Recall question | Name two things AKS gives you that you had to add yourself on EKS, and one that went the other way. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Three terminals, three clouds, the same JSON.
- Numbers marked * are practice numbers until measured on your own run.
