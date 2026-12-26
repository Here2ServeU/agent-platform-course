# Lesson 12: The Customs Seal (Signed Releases)

30–45 minutes* · cloud steps cost money while they run · version `v1.0.0`

> **Core idea:** Prove what's in the box, and who packed it.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What's the difference between an SLO and an alert? *(The promise, and the warning that you're about to break it.)*
Type every command exactly as written, from the course folder.

## The story

Customs checks the seal and the packing list. A broken seal means the box doesn't board.

**Your station:** number 12 of 12. You seal the box.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> [SEAL]
```

**Three steps today:**

1. **List** what's inside
2. **Sign** it
3. **Ship** it with a one-day pass, not a key

## See it first

`git tag v1.0.0 && git push --tags`. A signed image, an SBOM, and release notes appear. `cosign verify` passes.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The packing list | every library inside the image | **SBOM (SPDX)** |
| The wax seal | proof of who built it | **cosign keyless signature** |
| A one-day pass instead of a key | the pipeline proves who it is each time | **OIDC to AWS, Azure, and Google Cloud** |

<details>
<summary>More words, for later in this lesson</summary>

- **Trivy / CodeQL scans**: known holes in the cargo *(the X-ray)*
</details>

## The picture

```
tag ──► build ──► scan ──► SBOM ──► sign (keyless) ──► GHCR ──► deploy via OIDC (no keys) ──► three clusters
```

---

## Build it

**Guess first:** someone swaps the box for a copy. Will the seal still match?

1. Set up OIDC trust for GitHub on each cloud, following `docs/oidc-setup.md`
2. Add the repo variables `deploy.yml` reads
3. Tag `v1.0.0` and watch `release` run
4. `./scripts/verify-release.sh OWNER/REPO v1.0.0`
5. FINAL RECAP: light the whole map, then `make teardown` on every cloud

---

## Break it, then fix it

Check the seal on a version that you never signed:

```bash
./scripts/verify-release.sh OWNER/REPO v9.9.9
```

It must fail, because there's no such release. That's what you want from a guard: **it says no unless there's proof.** Now check
the version that you did sign.

## Lab

**Your job:** sign a release, and prove it.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Set up OIDC trust for GitHub on each cloud, following `docs/oidc-setup.md`
- [ ] Add the repo variables `deploy.yml` reads
- [ ] Tag `v1.0.0` and watch `release` run
- [ ] `./scripts/verify-release.sh OWNER/REPO v1.0.0`
- [ ] FINAL RECAP: light the whole map, then `make teardown` on every cloud

## Checkpoint

```bash
./scripts/verify-release.sh OWNER/REPO v1.0.0
```

**You should see** `Verified OK`. All CI badges are green, and `whereami` answers on three clouds.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `Not authorized to perform sts:AssumeRoleWithWebIdentity` | AWS is waiting for a different repo or environment name | The role's trust policy `sub` doesn't match `repo:OWNER/REPO:environment:aws-dev`. |
| Trivy fails the build on a base-image CVE | The box is built on something with a known hole | Rebuild on the newest `python:3.12-slim`. If there's no fix yet, it's ignored by `ignore-unfixed`. |

## Self-check

1. What does a signature prove?
2. Why use a one-day pass and not a key?

<details><summary>Answers</summary>

1. Who built the box, and that nobody changed it since.
2. A stolen pass soon stops working. A stolen key works until you notice.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "I sign what I ship because..."

## Your win

**You built it from zero. You are a builder.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Did you use a cloud?** Run `make teardown CLOUD=aws` (or `azure`, or `gcp`), so it stops charging you.

**All 12 blocks are lit. You finished the last course.**

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
