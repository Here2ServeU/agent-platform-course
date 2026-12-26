# Lesson 7: The Google Harbor (GKE)

30–45 minutes* · costs money while a cluster runs · version `v0.7.0`

> **Core idea:** Choose a port by price or place, not because you're stuck.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What stayed the same when you moved to Azure? *(The box, the chart and the app.)*
Type every command exactly as written, from the course folder.

## The story

The third port. Now you can choose a port by price, by location, or by customer, not because your cargo only fits one.

**Your station:** number 7 of 12. You open the Google harbor.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> [GOOGLE] -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Build** the harbor on Google Cloud
2. **Send** the same box
3. **Close** the harbors you don't need

## See it first

`"cloud":"gcp"`: one image, three clouds, no code changes.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The fence | which pods may talk | **Dataplane V2 (NetworkPolicy built in)** |
| The gate badge | pods get Google permissions without keys | **Workload Identity Federation** |
| The dock workers' own badge | nodes get only the rights they need | **least-privilege node service account** |

<details>
<summary>More words, for later in this lesson</summary>

- **release channel**: Google keeps versions current *(the update schedule)*
</details>

## The picture

```
VPC + secondary ranges ─ GKE (Dataplane V2) ─ node pool with its own service account ─ Workload Identity
```

---

## Build it

**Guess first:** three clouds, one box. Which word in the answer will change?

1. Fill in `terraform.tfvars` (project, your IP)
2. `terraform apply` in `infra/envs/gcp-dev`
3. Run the `kubeconfig_command` output
4. Helm install with `values-gke.yaml`
5. Smoke test, then run `make teardown CLOUD=…` on any cloud you're done with

---

## Break it, then fix it

Send the box with the wrong settings card. Install it on Google with `values-aks.yaml` instead of `values-gke.yaml`, port-forward
again, and run `./scripts/smoke.sh`.

Look at `cloud` in the answer. The app is telling you what the card says, not where it is. Install it again with
`values-gke.yaml`. **Running isn't the same as right.**

## Lab

**Your job:** open the third harbor, then tear down what you don't need.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Fill in `terraform.tfvars` (project, your IP)
- [ ] `terraform apply` in `infra/envs/gcp-dev`
- [ ] Run the `kubeconfig_command` output
- [ ] Helm install with `values-gke.yaml`
- [ ] Smoke test, then run `make teardown CLOUD=…` on any cloud you're done with

## Checkpoint

```bash
kubectl get nodes
```

**You should see** nodes `Ready`; whereami says `gcp`.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `googleapi: Error 403: Kubernetes Engine API has not been used` | Google keeps this service off until you ask | `gcloud services enable container.googleapis.com compute.googleapis.com` |
| `gke-gcloud-auth-plugin not found` | One login plugin is missing | `gcloud components install gke-gcloud-auth-plugin` |

## Self-check

1. What's the same on all three clouds?
2. Why tear a harbor down when you're done?

<details><summary>Answers</summary>

1. The box, the chart and the code.
2. It charges you while it runs, even when nobody uses it.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "I can choose any cloud because..."

## Your win

**One box, three clouds, no code changes.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Done for today?** Run `make teardown CLOUD=gcp`, so it stops charging you.

Go to **[Lesson 8: The Berths (Many Tenants)](08-the-berths.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
