# Lesson 6: The Azure Harbor (AKS)

30–45 minutes* · costs money while a cluster runs · version `v0.6.0`

> **Core idea:** A new port. The same box.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** Which part of EKS does AWS run? *(The control plane.)*
Type every command exactly as written, from the course folder.

## The story

A second port in another country. The cranes look a little different, but your containers fit exactly the same.

**Your station:** number 6 of 12. You open the Azure harbor.

```text
pack -> check -> practice -> draw -> AWS -> [AZURE] -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Build** the harbor on Azure
2. **Log in** with a company account
3. **Send** the same box

## See it first

The same `whereami` call returns `"cloud":"azure"`.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The ID desk | people log in with company accounts | **Entra ID + Azure RBAC, local accounts off** |
| The fence | which pods may talk | **Cilium NetworkPolicy** |
| The gate badge | pods get Azure permissions without keys | **Workload Identity** |

<details>
<summary>More words, for later in this lesson</summary>

- **auto-upgrade channel + maintenance window**: upgrades happen at a quiet time *(the weekly maintenance window)*
</details>

## The picture

```
resource group ─ AKS (Entra ID login, Azure RBAC) ─ CNI Overlay + Cilium ─ Workload ID ─ Log Analytics
```

---

## Build it

**Guess first:** how many lines of the app must change for Azure?

1. Fill in `terraform.tfvars` (subscription, your admin group, your IP)
2. `terraform apply` in `infra/envs/azure-dev`
3. `az aks get-credentials …` then `kubelogin convert-kubeconfig -l azurecli`
4. Helm install with `values-aks.yaml`
5. Smoke test, then compare the EKS and AKS Terraform side by side

---

## Break it, then fix it

Talk to the wrong harbor on purpose. You now have more than one, and `kubectl` talks to only one at a time:

```bash
kubectl config get-contexts
kubectl config current-context
```

Switch to another harbor with `kubectl config use-context NAME`, and run `kubectl get nodes`. **You should see** different
machines, with no warning at all. Switch back. **Before you change anything, check which harbor you're in.**

## Lab

**Your job:** open a second harbor, and compare it with the first.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Fill in `terraform.tfvars` (subscription, your admin group, your IP)
- [ ] `terraform apply` in `infra/envs/azure-dev`
- [ ] `az aks get-credentials …` then `kubelogin convert-kubeconfig -l azurecli`
- [ ] Helm install with `values-aks.yaml`
- [ ] Smoke test, then compare the EKS and AKS Terraform side by side

## Checkpoint

```bash
kubectl get nodes
```

**You should see** nodes `Ready`; whereami says `azure`.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `kubelogin is not installed` | One login tool is missing | `az aks install-cli`, then open a new terminal. |
| `Forbidden` with your own account | Azure knows you, but you're not in the admin group | Your user needs to be in `admin_group_object_ids`, or hold an Azure Kubernetes RBAC role on the cluster. |

## Self-check

1. What stayed the same when you moved to Azure?
2. Why turn off local accounts?

<details><summary>Answers</summary>

1. The box, the chart and the app. Only the settings and the blueprint changed.
2. Everyone logs in as themselves, so you know who did what.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "Moving to a second cloud was easy because..."

## Your win

**The same box runs on two clouds.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Done for today?** Run `make teardown CLOUD=azure`, so it stops charging you.

Go to **[Lesson 7: The Google Harbor (GKE)](07-harbor-on-google-gke.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
