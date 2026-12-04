#!/usr/bin/env python3
"""Build the lesson history: one commit, one tag, and one start branch per lesson.

Reads docs/lessons/manifest.txt, then builds a separate branch, `course-history`,
from the current commit (or --from REF):

    commit "lesson 00: ..."  ->  branch lesson-01-start
    commit "lesson 01: ..."  ->  tag v0.1.0, branch lesson-02-start
    ...
    commit "lesson 12: ..."  ->  tag v1.0.0

`main` is never touched. Nothing is pushed. When you are happy, push with the
command the script prints.

Usage:
    python3 scripts/build-lesson-history.py            # dry run: show the plan
    python3 scripts/build-lesson-history.py --apply    # create branch, tags, start branches
    python3 scripts/build-lesson-history.py --apply --force   # replace existing ones
"""

from __future__ import annotations

import argparse
import fnmatch
import re
import subprocess
import sys
import tempfile
from pathlib import Path

MANIFEST = "docs/lessons/manifest.txt"
HISTORY_BRANCH = "course-history"


def git(*args: str, cwd: str | None = None, capture: bool = True) -> str:
    result = subprocess.run(["git", *args], cwd=cwd, check=True, text=True, capture_output=capture)
    return result.stdout.strip() if capture else ""


def tag_for(lesson: int) -> str | None:
    if lesson == 0:
        return None
    return "v1.0.0" if lesson == 12 else f"v0.{lesson}.0"


def parse_manifest(text: str) -> list[tuple[int, str, list[str]]]:
    lessons: list[tuple[int, str, list[str]]] = []
    for raw in text.splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        header = re.fullmatch(r"\[(\d\d)\]\s*(.+)", line)
        if header:
            lessons.append((int(header.group(1)), header.group(2), []))
        elif lessons:
            lessons[-1][2].append(line)
        else:
            sys.exit(f"manifest: pattern before any [NN] header: {line}")
    numbers = [n for n, _, _ in lessons]
    if numbers != list(range(len(numbers))):
        sys.exit(f"manifest: lessons must be 00, 01, 02... in order, got {numbers}")
    return lessons


def assign(files: list[str], lessons: list[tuple[int, str, list[str]]]) -> dict[int, list[str]]:
    plan: dict[int, list[str]] = {n: [] for n, _, _ in lessons}
    strays = []
    for path in files:
        owner = next(
            (n for n, _, pats in lessons if any(fnmatch.fnmatch(path, p) for p in pats)),
            None,
        )
        if owner is None:
            strays.append(path)
        else:
            plan[owner].append(path)
    if strays:
        sys.exit(
            "These files match no lesson in the manifest. Add them, then rerun:\n  "
            + "\n  ".join(strays)
        )
    return plan


def main() -> None:
    ap = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    ap.add_argument(
        "--from", dest="ref", default="HEAD", help="commit to build from (default HEAD)"
    )
    ap.add_argument(
        "--apply", action="store_true", help="create the branch, tags, and start branches"
    )
    ap.add_argument("--force", action="store_true", help="replace existing tags and branches")
    args = ap.parse_args()

    root = git("rev-parse", "--show-toplevel")
    src = git("rev-parse", args.ref, cwd=root)
    files = git("ls-tree", "-r", "--name-only", src, cwd=root).splitlines()
    lessons = parse_manifest(git("show", f"{src}:{MANIFEST}", cwd=root))
    plan = assign(files, lessons)

    for n, title, _ in lessons:
        tag = tag_for(n) or "(no tag)"
        print(f"lesson {n:02d}  {tag:9s} +{len(plan[n]):3d} files  {title}")
    if not args.apply:
        print("\nDry run only. Rerun with --apply to create the branch, tags, and start branches.")
        return

    existing_tags = set(git("tag", "--list", cwd=root).splitlines())
    existing_branches = set(
        git("branch", "--list", "--format=%(refname:short)", cwd=root).splitlines()
    )
    wanted_tags = {t for n, _, _ in lessons if (t := tag_for(n))}
    wanted_branches = {HISTORY_BRANCH} | {f"lesson-{n:02d}-start" for n, _, _ in lessons if n > 0}
    clash = sorted((wanted_tags & existing_tags) | (wanted_branches & existing_branches))
    if clash and not args.force:
        sys.exit("Already exist (use --force to replace): " + ", ".join(clash))

    commits: dict[int, str] = {}
    with tempfile.TemporaryDirectory() as tmp:
        work = str(Path(tmp) / "history")
        git("worktree", "add", "--detach", "-q", work, src, cwd=root)
        try:
            git("checkout", "-q", "--orphan", f"{HISTORY_BRANCH}-build", cwd=work)
            git("rm", "-rfq", "--cached", ".", cwd=work)
            git("clean", "-fdxq", cwd=work)
            for n, title, _ in lessons:
                if plan[n]:
                    git("checkout", src, "--", *plan[n], cwd=work)
                git("commit", "-q", "--allow-empty", "-m", f"lesson {n:02d}: {title}", cwd=work)
                commits[n] = git("rev-parse", "HEAD", cwd=work)
        finally:
            git("worktree", "remove", "--force", work, cwd=root)

    last = commits[max(commits)]
    if git("diff", "--name-only", src, last, cwd=root):
        sys.exit("The final lesson does not match the source tree. Nothing was tagged.")

    force = ["-f"] if args.force else []
    git("branch", *force, HISTORY_BRANCH, last, cwd=root)
    git("branch", "-D", f"{HISTORY_BRANCH}-build", cwd=root)
    for n, title, _ in lessons:
        tag = tag_for(n)
        if tag:
            git("tag", *force, "-a", tag, commits[n], "-m", f"lesson {n:02d}: {title}", cwd=root)
        if n > 0:
            git("branch", *force, f"lesson-{n:02d}-start", commits[n - 1], cwd=root)

    start_branches = " ".join(f"lesson-{n:02d}-start" for n, _, _ in lessons if n > 0)
    print(f"\nDone. {HISTORY_BRANCH} matches {args.ref} exactly.")
    print("Review it:  git log --oneline course-history")
    print("Push it (only when ready):")
    print(f"  git push {'--force ' if args.force else ''}origin {HISTORY_BRANCH} {start_branches}")
    print(f"  git push {'--force ' if args.force else ''}origin --tags")


if __name__ == "__main__":
    main()
