# Lesson 8: The Berths (Many Tenants)

30–45 minutes* · free on the practice harbor · version `v0.8.0`

> **Core idea:** Every tenant gets a fence, a limit and a key.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** Why tear a harbor down when you're done? *(It charges you while it runs.)*
Type every command exactly as written, from the course folder.

## The story

A marina rents slips to many boat owners. Each slip has a fence, a size limit, and a key that only fits that slip.

**Your station:** number 8 of 12. You give each tenant a berth.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> [BERTHS] -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Create** three tenants from three small files
2. **Try** to cross a fence
3. **Add** a fourth tenant with one command

## See it first

Three tenants (alpha, bravo, charlie) on one cluster. A pod in alpha tries to reach bravo and is blocked.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The slip | one tenant's private space | **namespace `tenant-<name>`** |
| The size limit | how much CPU and memory they may use | **ResourceQuota + LimitRange** |
| The fence | no traffic in or out unless allowed | **default-deny NetworkPolicy** |

<details>
<summary>More words, for later in this lesson</summary>

- **RoleBinding to admin/edit/view groups**: who may change what *(the key)*
- **Pod Security Admission: restricted**: no root, no privileged pods *(the house rules)*
</details>

## The picture

```
tenants/alpha.yaml ──► tenant chart ──► namespace · quota · limits · RoleBindings · default-deny · agents service account
```

---

## Build it

**Guess first:** a pod in alpha calls a pod in bravo. Will it get through?

1. `make chart-render` and read the output for `tenants/alpha.yaml`
2. `helm install alpha deploy/charts/tenant -f tenants/alpha.yaml` (repeat for bravo and charlie)
3. Run a test pod in alpha and try to reach a pod in bravo (blocked)
4. Try to run a root pod in alpha (rejected)
5. `make tenant NAME=delta`, then open a PR. RECAP: name every block on the map

---

## Break it, then fix it

Ask for a berth with a bad name. The capital letter is the mistake:

```bash
./scripts/new-tenant.sh Delta
```

**You should see:**

```text
name must be a lowercase DNS label
```

It stopped before it made anything. Try `make tenant NAME=delta`, and it works. **The best time to catch a mistake is before
it's real.**

## Lab

**Your job:** prove that the fences hold.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] `make chart-render` and read the output for `tenants/alpha.yaml`
- [ ] `helm install alpha deploy/charts/tenant -f tenants/alpha.yaml` (repeat for bravo and charlie)
- [ ] Run a test pod in alpha and try to reach a pod in bravo (blocked)
- [ ] Try to run a root pod in alpha (rejected)
- [ ] `make tenant NAME=delta`, then open a PR. RECAP: name every block on the map

## Checkpoint

```bash
kubectl get ns -l app.kubernetes.io/part-of=agent-platform
```

**You should see** 3 tenant namespaces.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| A cross-tenant call still works on kind | The practice harbor may not have a fence builder | kind's default CNI doesn't enforce NetworkPolicy. Install Calico or Cilium on kind, or test on a cloud cluster. |
| `values don't meet the specifications of the schema` | The name breaks a rule: small letters, numbers and dashes only | Your tenant name has capitals or symbols. Use lowercase letters, numbers, and dashes. |

## Self-check

1. What does every tenant get?
2. Which file asks for all of it?

<details><summary>Answers</summary>

1. A space, a limit, keys, a fence, and its own identity.
2. One: `tenants/<name>.yaml`.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "Many teams can share one platform safely because..."

## Your win

**Many tenants, one platform, and nobody can reach their neighbor.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Did you use a cloud?** Run `make teardown CLOUD=aws` (or `azure`, or `gcp`), so it stops charging you.

Go to **[Lesson 9: The Crew (AI Agents with ARK)](09-the-crew-ark.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
