# Lesson 00 — Welcome: the finished harbor first

**Time:** about 10 minutes · **Map:** 0 of 12 blocks built

## What you'll build

Watch the finished platform before you write any code:

1. `curl …/api/v1/whereami` answers `aws`, then `azure`, then `gcp`: one image, three clouds.
2. A pull request adds `tenants/delta.yaml`. A minute later, Tenant Delta has its own fenced berth on every cluster.
3. Tenant Alpha sends a Query to its ARK agent, and the answer appears. Tenant Bravo can't see or reach any of it.
4. Someone breaks the API. The control tower's alert fires, and the runbook fixes it.

`[PLACEHOLDER: recorded walkthrough of v1.0]`

## Who this is for

Complete beginners who can open a terminal. Each new tool is explained in under 60 seconds the first time it appears.

## What you need

Run `./scripts/check-prereqs.sh`. Lessons 01–04 need only Docker, Python, make, kubectl, Helm, kind, and Terraform. Each cloud lesson needs only that cloud's CLI and an account you're allowed to spend in.

## How each lesson works

**SEE IT → UNDERSTAND IT → BUILD IT → CHECK IT → REMEMBER IT.** Every lesson ends with a green check and one recall question. If you get stuck, every lesson has two "Stuck?" cards for the most common errors.

> Start at v0.1. Your map starts empty.
