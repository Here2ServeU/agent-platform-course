# Lesson 12 — Sealed and signed: supply chain, OIDC deploys, and the finished platform

**Tag:** `v1.0.0` · **Time:** 30–45 minutes · **Map:** 12 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the customs seal** (you can prove what's in every box and who packed it).

---

## 1. SEE IT

`git tag v1.0.0 && git push --tags`. A signed image, an SBOM, and release notes appear. `cosign verify` passes.

---

## 2. UNDERSTAND IT

**Concrete.** Customs checks the seal and the packing list. A broken seal means the box doesn't board.

**Picture.**

```
tag ──► build ──► scan ──► SBOM ──► sign (keyless) ──► GHCR ──► deploy via OIDC (no keys) ──► three clusters
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the packing list | every library inside the image | **SBOM (SPDX)** |
| the wax seal | proof of who built it | **cosign keyless signature** |
| the X-ray | known holes in the cargo | **Trivy / CodeQL scans** |
| a one-day pass instead of a key | the pipeline proves who it is each time | **OIDC to AWS, Azure, and Google Cloud** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-12-start`.

1. Set up OIDC trust for GitHub on each cloud, following `docs/oidc-setup.md` (do this before recording)
2. Add the repo variables `deploy.yml` reads
3. Tag `v1.0.0` and watch `release` run
4. `./scripts/verify-release.sh OWNER/REPO v1.0.0`
5. FINAL RECAP: light the whole map, then `make teardown` on every cloud

---

## 4. CHECK IT

```
cosign verify … → `Verified OK`; all CI badges green; whereami on three clouds
```

Compare with the answer: `git diff lesson-12-start..v1.0.0`

### Stuck?

| You see | Fix |
|---|---|
| `Not authorized to perform sts:AssumeRoleWithWebIdentity` | The role's trust policy `sub` doesn't match `repo:OWNER/REPO:environment:aws-dev`. |
| Trivy fails the build on a base-image CVE | Rebuild on the newest `python:3.12-slim`. If there's no fix yet, it's ignored by `ignore-unfixed`. |

---

## 5. REMEMBER IT

**Recall question:** *Name every block on the map, using all three of its names.*

**On the map:** **the customs seal** lights up (OIDC deploys, SBOM, signed images, scans).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v1.0.0`: Sealed and signed |
| Block added | the customs seal / you can prove what's in every box and who packed it / OIDC deploys, SBOM, signed images, scans |
| Where it lives | customs · `.github/workflows/release.yml`, `deploy.yml`, `security.yml` |
| You-do checklist | 1) Set up OIDC trust for GitHub on each cloud, following docs/oidc-setup.md 2) Add the repo variables deploy.yml reads 3) Tag v1.0.0 and watch release run 4) ./scripts/verify-release.sh OWNER/REPO v1.0.0 5) FINAL RECAP: light the whole map, then make teardown on every cloud |
| Checkpoint | `cosign verify … → `Verified OK`; all CI badges green; whereami on three clouds` |
| Stuck? cards | `Not authorized to perform sts:AssumeRoleWithWebIdentity` · Trivy fails the build on a base-image CVE |
| Recall question | Name every block on the map, using all three of its names. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Three clouds, many tenants, one signed image. "You built this from zero. You are a builder."
- Numbers marked * are practice numbers until measured on your own run.
