# Lesson 5: The AWS Harbor (EKS)

30–45 minutes* · costs money while a cluster runs · version `v0.5.0`

> **Core idea:** AWS runs the port. You bring the cargo.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What's the difference between plan and apply? *(Plan shows it. Apply does it.)*
Type every command exactly as written, from the course folder.

## The story

You rent a berth at a big commercial port. They run the cranes and the gate. You bring the cargo.

**Your station:** number 5 of 12. You open the AWS harbor.

```text
pack -> check -> practice -> draw -> [AWS] -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Build** the harbor from the blueprint
2. **Send** the same box you packed in Lesson 1
3. **Ask** it where it lives

## See it first

`curl …/whereami` returns `"cloud":"aws"`, using the same image as lesson 01.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The port authority | AWS runs the control plane | **EKS control plane** |
| The docks | the machines that run pods | **managed node group** |
| The gate badge | pods get AWS permissions without keys | **IRSA / EKS Pod Identity** |

<details>
<summary>More words, for later in this lesson</summary>

- **VPC CNI NetworkPolicy**: which pods may talk *(the fence)*
</details>

## The picture

```
VPC ─ private subnets ─ managed node group ─ EKS control plane (AWS runs it) ─ IRSA for identity
```

---

## Build it

**Guess first:** it's the same box. What will `whereami` say now?

1. Fill in `terraform.tfvars` with your IP
2. `terraform apply` in `infra/envs/aws-dev` (about 15 minutes*, so take a break)
3. Run the `kubeconfig_command` output
4. `helm upgrade --install harbor-api deploy/charts/harbor-api -f deploy/charts/harbor-api/values-eks.yaml` with your image
5. Port-forward and run `./scripts/smoke.sh`

---

## Break it, then fix it

Once the app answers, send a box that doesn't exist:

```bash
kubectl set image deployment/harbor-api '*=harbor-api:nope'
kubectl get pods
```

**You should see** a new pod that can't start, with `ErrImagePull` or `ImagePullBackOff`. The old pods keep answering. Kubernetes
doesn't close the old berth until the new box is ready. Undo it:

```bash
kubectl rollout undo deployment/harbor-api
```

## Lab

**Your job:** open your first real harbor, and close it again.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Fill in `terraform.tfvars` with your IP
- [ ] `terraform apply` in `infra/envs/aws-dev` (about 15 minutes*, so take a break)
- [ ] Run the `kubeconfig_command` output
- [ ] `helm upgrade --install harbor-api deploy/charts/harbor-api -f deploy/charts/harbor-api/values-eks.yaml` with your image
- [ ] Port-forward and run `./scripts/smoke.sh`

## Checkpoint

```bash
kubectl get nodes
```

**You should see** 2 nodes `Ready`; whereami says `aws`.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `You must be logged in to the server (Unauthorized)` | AWS knows you, but this cluster doesn't | Your IAM identity has no access entry. Use the same identity that ran Terraform, or add an access entry. |
| Nodes never join the cluster | The machines can't reach the internet to join | Private subnets need the NAT gateway. Check that `enable_nat_gateway = true` applied. |

## Self-check

1. Which part does AWS run, and which part do you run?
2. How does a pod get AWS permissions with no key?

<details><summary>Answers</summary>

1. AWS runs the control plane. You run your app, and choose the machines.
2. It wears a badge: a role tied to its service account.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "Renting a port is easier than building one because..."

## Your win

**Your box runs on AWS, and you didn't change a line of code.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Done for today?** Run `make teardown CLOUD=aws`, so it stops charging you.

Go to **[Lesson 6: The Azure Harbor (AKS)](06-harbor-on-azure-aks.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
