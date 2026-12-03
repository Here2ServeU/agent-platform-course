# Lesson 05 — Harbor on AWS: EKS

**Tag:** `v0.5.0` · **Time:** 30–45 minutes · **Map:** 5 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the AWS harbor** (the same harbor, rented from AWS).

---

## 1. SEE IT

`curl …/whereami` returns `"cloud":"aws"`, using the same image as lesson 01.

---

## 2. UNDERSTAND IT

**Concrete.** You rent a berth at a big commercial port. They run the cranes and the gate. You bring the cargo.

**Picture.**

```
VPC ─ private subnets ─ managed node group ─ EKS control plane (AWS runs it) ─ IRSA for identity
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the port authority | AWS runs the control plane | **EKS control plane** |
| the docks | the machines that run pods | **managed node group** |
| the gate badge | pods get AWS permissions without keys | **IRSA / EKS Pod Identity** |
| the fence | which pods may talk | **VPC CNI NetworkPolicy** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-05-start`.

1. Fill in `terraform.tfvars` with your IP
2. `terraform apply` in `infra/envs/aws-dev` (about 15 min, so record the wait as a cutaway)
3. Run the `kubeconfig_command` output
4. `helm upgrade --install harbor-api deploy/charts/harbor-api -f deploy/charts/harbor-api/values-eks.yaml` with your image
5. Port-forward and run `./scripts/smoke.sh`

---

## 4. CHECK IT

```
kubectl get nodes   →   2 nodes `Ready`; whereami says `aws`
```

Compare with the answer: `git diff lesson-05-start..v0.5.0`

### Stuck?

| You see | Fix |
|---|---|
| `You must be logged in to the server (Unauthorized)` | Your IAM identity has no access entry. Use the same identity that ran Terraform, or add an access entry. |
| Nodes never join the cluster | Private subnets need the NAT gateway. Check that `enable_nat_gateway = true` applied. |

---

## 5. REMEMBER IT

**Recall question:** *Which part of EKS does AWS run, and which part do you run?*

**On the map:** **the AWS harbor** lights up (Amazon EKS).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.5.0`: Harbor on AWS |
| Block added | the AWS harbor / the same harbor, rented from AWS / Amazon EKS |
| Where it lives | harbor #1 · `infra/envs/aws-dev/`, `values-eks.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars with your IP 2) terraform apply in infra/envs/aws-dev 3) Run the kubeconfig_command output 4) helm upgrade --install harbor-api deploy/charts/harbor-api -f deploy/charts/harbor-api/values-eks.yaml with your image 5) Port-forward and run ./scripts/smoke.sh |
| Checkpoint | `kubectl get nodes   →   2 nodes `Ready`; whereami says `aws`` |
| Stuck? cards | `You must be logged in to the server (Unauthorized)` · Nodes never join the cluster |
| Recall question | Which part of EKS does AWS run, and which part do you run? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Split screen: laptop says `local`, EKS says `aws`. Same image digest.
- Numbers marked * are practice numbers until measured on your own run.
