# Lesson 02 — The inspection station: tests and CI on every pull request

**Tag:** `v0.2.0` · **Time:** 30–45 minutes · **Map:** 2 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the inspection station** (every box is checked before it ships).

---

## 1. SEE IT

Open a pull request with a broken test. Watch the red ✘ block the merge. Fix it and watch it turn green.

---

## 2. UNDERSTAND IT

**Concrete.** Before a box goes on a ship, an inspector checks the seal, the weight, and the label. A bad box never leaves the dock.

**Picture.**

```
pull request ──► [lint] [types] [tests] [build] [scan] ──► green = merge allowed
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the inspector | checks run automatically | **CI job** |
| the seal check | code style | **ruff lint/format** |
| the weight check | the right kinds of values | **mypy type check** |
| the test drive | does it actually work | **pytest unit + integration** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-02-start`.

1. Read `tests/unit/test_api.py` and run `make test`
2. Break `whereami()` on purpose and watch `make test` fail
3. Push a branch, open a PR, and watch `ci` run
4. Turn on branch protection: require `ci` and one review
5. Fix the bug and merge with a squash commit

---

## 4. CHECK IT

```
make check   →   ✅ lint  ✅ types  ✅ tests
```

Compare with the answer: `git diff lesson-02-start..v0.2.0`

### Stuck?

| You see | Fix |
|---|---|
| `ModuleNotFoundError: No module named 'app'` | Run pytest from the repo root. `pyproject.toml` adds `services/api` to the path. |
| CI is green locally but red on GitHub | Compare Python versions. CI pins 3.12, so run `python3 --version` locally. |

---

## 5. REMEMBER IT

**Recall question:** *What three checks does `make check` run, and which one caught your bug?*

**On the map:** **the inspection station** lights up (CI pipeline (GitHub Actions)).

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.2.0`: The inspection station |
| Block added | the inspection station / every box is checked before it ships / CI pipeline (GitHub Actions) |
| Where it lives | the gate · `.github/workflows/ci.yml`, `tests/` |
| You-do checklist | 1) Read tests/unit/test_api.py and run make test 2) Break whereami() on purpose and watch make test fail 3) Push a branch, open a PR, and watch ci run 4) Turn on branch protection: require ci and one review 5) Fix the bug and merge with a squash commit |
| Checkpoint | `make check   →   ✅ lint  ✅ types  ✅ tests` |
| Stuck? cards | `ModuleNotFoundError: No module named 'app'` · CI is green locally but red on GitHub |
| Recall question | What three checks does `make check` run, and which one caught your bug? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** A red ✘ on a PR turning green after a one-line fix.
- Numbers marked * are practice numbers until measured on your own run.
