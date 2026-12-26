# Lesson 4: The Blueprint Office (Terraform)

30–45 minutes* · free to plan, no harbor is built · version `v0.4.0`

> **Core idea:** Draw it before you build it.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What brought your deleted copy back? *(The Deployment keeps its promise of 2 copies.)*
Type every command exactly as written, from the course folder.

## The story

A builder never pours concrete from memory. The blueprint is reviewed, stored safely, and only one crew builds from it at a time.

**Your station:** number 4 of 12. You draw the blueprint.

```text
pack -> check -> practice -> [DRAW] -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Read** a blueprint
2. **Lock** the master copy in a safe place
3. **Plan** out loud, before you build

## See it first

`make tf-validate` checks all three cloud blueprints without spending a cent.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The blueprint | infrastructure written as code | **Terraform** |
| The master copy in the safe | the one true record | **remote state (S3 / Azure Blob / GCS)** |
| One crew at a time | no two builds collide | **state locking** |

<details>
<summary>More words, for later in this lesson</summary>

- **tags / labels**: who pays for what *(the owner's name on every crate)*
</details>

## The picture

```
module (reusable design) + env (dev settings) + remote state (the master copy, locked) ──► plan ──► review ──► apply
```

---

## Build it

**Guess first:** will checking three cloud blueprints cost any money?

1. Read `infra/modules/eks/main.tf` top to bottom (VPC, then the cluster)
2. Create a state bucket for your cloud and copy `backend.hcl.example`
3. `terraform init -backend-config=backend.hcl`
4. `terraform plan` and read it out loud: what will be created?
5. RECAP: name every block on the map before it's revealed

---

## Break it, then fix it

Smudge the blueprint. In `infra/modules/eks/main.tf`, delete the last closing `}` and save. Then run:

```bash
make tf-validate
```

**You should see** an error with the file's name and a line number. Nothing was built, so nothing broke, and it cost nothing.
Put the `}` back, and run it again.

## Lab

**Your job:** plan a harbor, without building it.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Read `infra/modules/eks/main.tf` top to bottom (VPC, then the cluster)
- [ ] Create a state bucket for your cloud and copy `backend.hcl.example`
- [ ] `terraform init -backend-config=backend.hcl`
- [ ] `terraform plan` and read it out loud: what will be created?
- [ ] RECAP: name every block on the map before it's revealed

## Checkpoint

```bash
make tf-fmt tf-validate
```

**You should see** `Success! The configuration is valid.` ×6.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `Error: Backend initialization required` | Terraform doesn't know where the master copy is yet | Run `terraform init -backend-config=backend.hcl` first. |
| `Unsupported argument` in a module | Your plugin is older than the blueprint needs | Your provider version is older than the pin. Run `terraform init -upgrade`. |

## Self-check

1. Why lock the master copy?
2. What's the difference between plan and apply?

<details><summary>Answers</summary>

1. So two people can't build at the same time and undo each other's work.
2. Plan shows what would change. Apply changes it.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "A blueprint comes first because..."

## Your win

**You can plan a whole cloud before you spend a cent.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

Go to **[Lesson 5: The AWS Harbor (EKS)](05-harbor-on-aws-eks.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
