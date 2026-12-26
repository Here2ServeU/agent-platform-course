# How the labs work: start branches and answer tags

> **Not published yet.** The start branches and answer tags come out as each lesson is recorded. The "Tag cut" column in
> [PROGRESS.md](../PROGRESS.md) shows which ones are ready. Until then, work on `main`: every file you need is already there.

Every lesson has two Git refs in the course repo:

| Ref | What it holds |
|---|---|
| `lesson-NN-start` (branch) | the repo exactly as it was **before** lesson NN; you build on this |
| `v0.N.0` (tag; lesson 12 is `v1.0.0`) | the repo **after** lesson NN; the answer key |

## For members (once)

1. Accept the GitHub invite to the course organization.
2. Open the course repo and click **Use this template** → create a **private** repo in your
   own account. That's your copy: your PRs, your Actions, your cloud logins all point at it.
3. Clone your copy, then add the course repo as a second remote so you can fetch lesson refs:

```bash
git clone https://github.com/<you>/agent-platform-course.git && cd agent-platform-course
git remote add course https://github.com/<course-org>/agent-platform-course.git
git fetch course --tags
```

## For members (every lesson)

```bash
git fetch course --tags                              # pick up fixes
git switch -c my-lesson-05 course/lesson-05-start    # start the lesson
# ...build it...
git diff course/lesson-05-start..v0.5.0              # compare with the answer
git push -u origin my-lesson-05                      # your CI runs on your copy
```

## For the instructor: building the lesson refs

The refs are generated from `main` by `scripts/build-lesson-history.py`, using the
file-to-lesson map in `docs/lessons/manifest.txt`. It builds a separate `course-history`
branch (one commit per lesson), then the tags and start branches from it. It never
touches `main` and never pushes.

```bash
python3 scripts/build-lesson-history.py              # dry run: see what each lesson adds
python3 scripts/build-lesson-history.py --apply      # create branch, tags, start branches
git log --oneline course-history                     # review
# push with the exact command the script prints
```

After you fix a lesson, rerun with `--apply --force` and force-push the printed refs.
Members get the fix with `git fetch course --tags`.

Rules the script enforces:
- Every file in the repo must belong to a lesson in the manifest, or it stops and lists the strays.
- The last lesson must match `main` exactly, or nothing is tagged.

Known simplification: files that change across lessons (README, Makefile, chart values)
appear in their final form at the lesson that first needs them. The Makefile skips
targets whose folders don't exist yet, so every tag passes CI.
