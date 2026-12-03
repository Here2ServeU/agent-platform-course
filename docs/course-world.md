# The course world: the harbor

Every block has three names: the **metaphor** (to picture it), **plain words** (to explain it), and the **real term** (to search for it and use at work).

| # | Metaphor | Plain words | Real term | Lives in |
|---|---|---|---|---|
| 1 | The cargo | our app in a box that runs anywhere | container image | `services/api/` |
| 2 | The inspection station | every change is checked before it ships | CI (GitHub Actions) | `.github/workflows/ci.yml` |
| 3 | The practice harbor | a free harbor on your laptop | kind + Helm | `deploy/kind/`, `deploy/charts/harbor-api/` |
| 4 | The blueprint office | we draw it before we build it | Terraform + remote state | `infra/` |
| 5 | The AWS harbor | a rented harbor at AWS | Amazon EKS | `infra/envs/aws-dev/` |
| 6 | The Azure harbor | a rented harbor at Azure | Azure AKS | `infra/envs/azure-dev/` |
| 7 | The Google harbor | a rented harbor at Google | Google GKE | `infra/envs/gcp-dev/` |
| 8 | The berths | each customer's fenced space | tenant namespace + quota + RBAC + NetworkPolicy | `deploy/charts/tenant/`, `tenants/` |
| 9 | The crew | each tenant's AI helpers | ARK Model / Agent / MCPServer / Team / Query | `deploy/ark/` |
| 10 | The harbor master's logbook | what's in Git is what runs | GitOps (Argo CD ApplicationSet) | `deploy/gitops/` |
| 11 | The control tower | see everything, hear the alarm early | OpenTelemetry, Prometheus, SLO alerts | `deploy/observability/` |
| 12 | The customs seal | prove what's in every box and who packed it | SBOM, cosign, OIDC deploys | `.github/workflows/release.yml` |

**Recap rule:** in lessons 04, 08, and 12, learners name each block *before* it's revealed on the map.
