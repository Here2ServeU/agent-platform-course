# ADR 0005 — kind as the practice harbor

**Status:** Accepted · **Date:** 2026-12-03

## Decision
Use kind (Kubernetes in Docker) for lessons 03 and 08. It's free, fast to create and delete, and works the same on every learner's machine.

## Consequences
- \+ Lessons 01–04 and most of 08 cost nothing.
- − kind's default CNI doesn't enforce NetworkPolicy. Lesson 08 has a "Stuck?" card for this and shows enforcement on a cloud cluster (or on kind with Cilium).
