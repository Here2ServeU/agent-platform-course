# How the labs work: starter branches and solution tags

Every lesson has two Git refs:

| Ref | What it holds |
|---|---|
| `lesson-NN-start` (branch) | the repo exactly as it was **before** the lesson; you build on this |
| `v0.N.0` (tag) | the repo **after** the lesson; the answer key |

```bash
git switch lesson-05-start        # begin lesson 05
# ...build...
git diff lesson-05-start..v0.5.0  # compare your work to the answer
```

## For the instructor: cutting a lesson

1. Finish the lesson's files on `main`, and keep `make check chart-render tf-validate` green.
2. `git branch lesson-NN-start <commit before the lesson>`
3. `git tag -a v0.N.0 -m "lesson NN: <block>"`, then add a CHANGELOG entry and update PROGRESS.md.
4. Push the branch and tag only after you've reviewed them. Nothing is pushed automatically.

**Current state:** the full design is in the repo. Lesson 01 is written in full, and lessons 02–12 are outlines. Tags get cut as each lesson is recorded and verified.
