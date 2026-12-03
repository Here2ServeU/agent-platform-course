# Lesson 04 — The blueprint office: Terraform, remote state, and tags (recap 1)

**Tag:** `v0.4.0` · **Time:** 30–45 minutes · **Map:** 4 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the blueprint office** (we draw the harbor before we build it).

---

## 1. SEE IT

`make tf-validate` checks all three cloud blueprints without spending a cent.

---

## 2. UNDERSTAND IT

**Concrete.** A builder never pours concrete from memory. The blueprint is reviewed, stored safely, and only one crew builds from it at a time.

**Picture.**

```
module (reusable design) + env (dev settings) + remote state (the master copy, locked) ──► plan ──► review ──► apply
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the blueprint | infrastructure written as code | **Terraform** |
| the master copy in the safe | the one true record | **remote state (S3 / Azure Blob / GCS)** |
| one crew at a time | no two builds collide | **state locking** |
| the owner's name on every crate | who pays for what | **tags / labels** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-04-start`.

1. Read `infra/modules/eks/main.tf` top to bottom (VPC, then the cluster)
2. Create a state bucket for your cloud and copy `backend.hcl.example`
3. `terraform init -backend-config=backend.hcl`
4. `terraform plan` and read it out loud: what will be created?
5. RECAP: name every block on the map before it's revealed

---

## 4. CHECK IT

```
make tf-fmt tf-validate   →   `Success! The configuration is valid.` ×6
```

Compare with the answer: `git diff lesson-04-start..v0.4.0`

### Stuck?

| You see | Fix |
|---|---|
| `Error: Backend initialization required` | Run `terraform init -backend-config=backend.hcl` first. |
| `Unsupported argument` in a module | Your provider version is older than the pin. Run `terraform init -upgrade`. |

---

## 5. REMEMBER IT

**Recall question:** *Why do we lock the state file, and what would happen without a lock?*

**On the map:** **the blueprint office** lights up (Terraform modules + remote state).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.4.0`: The blueprint office |
| Block added | the blueprint office / we draw the harbor before we build it / Terraform modules + remote state |
| Where it lives | the architect's office · `infra/modules/`, `infra/envs/` |
| You-do checklist | 1) Read infra/modules/eks/main.tf top to bottom 2) Create a state bucket for your cloud and copy backend.hcl.example 3) terraform init -backend-config=backend.hcl 4) terraform plan and read it out loud: what will be created? 5) RECAP: name every block on the map before it's revealed |
| Checkpoint | `make tf-fmt tf-validate   →   `Success! The configuration is valid.` ×6` |
| Stuck? cards | `Error: Backend initialization required` · `Unsupported argument` in a module |
| Recall question | Why do we lock the state file, and what would happen without a lock? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** One `terraform plan` that lists a whole cluster before it exists.
- Numbers marked * are practice numbers until measured on your own run.
