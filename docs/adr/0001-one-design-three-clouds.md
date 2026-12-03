# ADR 0001 — One platform design, three clouds

**Status:** Accepted · **Date:** 2026-12-03

## Context
Learners work at companies on AWS, Azure, or Google Cloud. A course tied to one cloud leaves two-thirds of them translating on their own.

## Decision
Build one platform design (the same app image, the same tenant chart, the same ARK resources) and apply it to EKS, AKS, and GKE with one Terraform module per cloud. Only values files and Terraform differ.

## Consequences
- \+ Learners see what's portable (Kubernetes, Helm, ARK, GitOps) and what isn't (IAM, networking, identity).
- \+ One recording of lessons 08–11 works on any cloud.
- − Three modules to maintain. We keep them small and pin provider versions.
- − Running all three at once costs more. The course tears down after every cloud lesson.
