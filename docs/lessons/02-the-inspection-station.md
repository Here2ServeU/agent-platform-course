# Lesson 2: The Inspection Station (Tests and CI)

30–45 minutes* · free, on your own computer · version `v0.2.0`

> **Core idea:** No box ships without a check.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** Why read the cloud name from a setting? *(So the same box runs everywhere.)*
Type every command exactly as written, from the course folder.

## The story

Before a box goes on a ship, an inspector checks the seal, the weight, and the label. A bad box never leaves the dock.

**Your station:** number 2 of 12. You check every box.

```text
pack -> [CHECK] -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Run** the checks on your laptop
2. **Break** something, and watch it get caught
3. **Open** a pull request, and let the robot check it

## See it first

Open a pull request with a broken test. Watch the red ✘ block the merge. Fix it and watch it turn green.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The inspector | checks run automatically | **CI job** |
| The seal check | code style | **ruff lint/format** |
| The test drive | does it actually work | **pytest unit + integration** |

<details>
<summary>More words, for later in this lesson</summary>

- **mypy type check**: the right kinds of values *(the weight check)*
</details>

## The picture

```
pull request ──► [lint] [types] [tests] [build] [scan] ──► green = merge allowed
```

---

## Build it

**Guess first:** how many checks does one command run?

1. Read `tests/unit/test_api.py` and run `make test`
2. Break `whereami()` on purpose and watch `make test` fail
3. Push a branch, open a PR, and watch `ci` run
4. Turn on branch protection: require `ci` and one review
5. Fix the bug and merge with a squash commit

---

## Break it, then fix it

In `services/api/app/main.py`, find `whereami()`. Change `"cloud": settings.cloud,` to `"cloud": "aws",`. Then run:

```bash
make test
```

**You should see** a test fail. The code now says `aws` everywhere, even on your laptop. A person might read past that. The
inspector doesn't. Put `settings.cloud` back, and run `make check` until you see three ✅.

## Lab

**Your job:** send your own change through the inspection station.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Read `tests/unit/test_api.py` and run `make test`
- [ ] Break `whereami()` on purpose and watch `make test` fail
- [ ] Push a branch, open a PR, and watch `ci` run
- [ ] Turn on branch protection: require `ci` and one review
- [ ] Fix the bug and merge with a squash commit

## Checkpoint

```bash
make check
```

**You should see** ✅ lint  ✅ types  ✅ tests.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `ModuleNotFoundError: No module named 'app'` | pytest can't see the app from this folder | Run pytest from the repo root. `pyproject.toml` adds `services/api` to the path. |
| CI is green locally but red on GitHub | Two computers have two different Pythons | Compare Python versions. CI pins 3.12, so run `python3 --version` locally. |

## Self-check

1. What three checks does `make check` run?
2. Why block the merge button when a check fails?

<details><summary>Answers</summary>

1. Lint, types and tests.
2. So a broken change can't reach everyone else.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "A robot checks every change because..."

## Your win

**A broken change can't slip through.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

Go to **[Lesson 3: The Practice Harbor (kind and Helm)](03-the-practice-harbor.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
