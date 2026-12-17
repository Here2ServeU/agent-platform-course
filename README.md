# Agent Platform Course: many tenants, AI agents, three clouds

**Build one multi-tenant platform for AI agents (ARK on Kubernetes) and run it on Amazon EKS, Azure AKS, and Google GKE, starting from zero, one tagged block at a time.**

![The finished platform](docs/assets/finished-platform.gif)
`[PLACEHOLDER: record a GIF of v1.0: whereami on three clouds, a tenant onboarded by PR, an ARK query answered]`

```bash
make setup && make up && ./scripts/smoke.sh    # the first block, running in about 2 minutes
```

---

## What you'll have at the end (v1.0)

- **Three clusters** (EKS, AKS, GKE), built with Terraform, with remote state, tags, and a teardown command
- **Many tenants on each cluster.** Each one gets its own namespace, quota, RBAC, default-deny network policy, and workload identity.
- **AI agents per tenant with ARK.** Each tenant has a Model, Agents, MCP tools, Teams, and Queries, kept as reviewed YAML.
- **Tenants onboard by pull request.** One file in `tenants/`, and Argo CD rolls it out to every cluster.
- **A control tower.** OpenTelemetry (prompts redacted), Prometheus, Grafana, one SLO with a burn-rate alert, and cost per tenant.
- **A sealed supply chain.** CI on every PR, scans, an SBOM, signed images, and OIDC deploys with no long-lived keys.

## The course-world map: the harbor

```mermaid
flowchart LR
  subgraph Laptop["Your laptop"]
    C["📦 The cargo<br/>container image"]
    I["🔍 Inspection station<br/>CI"]
    P["🏗️ Practice harbor<br/>kind + Helm"]
    B["📐 Blueprint office<br/>Terraform"]
  end
  subgraph Clouds["Three real harbors"]
    E["AWS harbor<br/>EKS"]
    A["Azure harbor<br/>AKS"]
    G["Google harbor<br/>GKE"]
  end
  subgraph Each["Inside every harbor"]
    T["⚓ Berths<br/>tenant namespaces"]
    K["🧑‍✈️ The crew<br/>ARK agents"]
    L["📖 Harbor master's logbook<br/>GitOps"]
    O["🗼 Control tower<br/>OTel + SLOs"]
  end
  S["🔏 Customs seal<br/>SBOM + signing + OIDC"]
  C --> I --> P --> B --> E & A & G
  E & A & G --> T --> K
  L --> T
  O -.watches.-> K
  S --> E & A & G
```

> **Start at v0.1. Your map starts empty.** Each lesson lights up one block.

## The lessons

| # | Tag | Block (metaphor → real term) | Lesson |
|---|---|---|---|
| 00 | — | The finished harbor, shown first | [Welcome](docs/lessons/00-welcome.md) |
| 01 | v0.1.0 | The cargo → container image | [01](docs/lessons/01-the-cargo.md) |
| 02 | v0.2.0 | The inspection station → CI | [02](docs/lessons/02-the-inspection-station.md) |
| 03 | v0.3.0 | The practice harbor → kind + Helm | [03](docs/lessons/03-the-practice-harbor.md) |
| 04 | v0.4.0 | The blueprint office → Terraform + remote state · *recap 1* | [04](docs/lessons/04-the-blueprint-office.md) |
| 05 | v0.5.0 | The AWS harbor → EKS | [05](docs/lessons/05-harbor-on-aws-eks.md) |
| 06 | v0.6.0 | The Azure harbor → AKS | [06](docs/lessons/06-harbor-on-azure-aks.md) |
| 07 | v0.7.0 | The Google harbor → GKE | [07](docs/lessons/07-harbor-on-google-gke.md) |
| 08 | v0.8.0 | The berths → multi-tenant isolation · *recap 2* | [08](docs/lessons/08-the-berths.md) |
| 09 | v0.9.0 | The crew → ARK agents per tenant | [09](docs/lessons/09-the-crew-ark.md) |
| 10 | v0.10.0 | The harbor master's logbook → GitOps (Argo CD) | [10](docs/lessons/10-the-harbor-masters-logbook.md) |
| 11 | v0.11.0 | The control tower → OTel, SLOs, cost per tenant | [11](docs/lessons/11-the-control-tower.md) |
| 12 | v1.0.0 | The customs seal → supply chain + OIDC · *final recap* | [12](docs/lessons/12-sealed-and-signed.md) |

Progress: see [PROGRESS.md](PROGRESS.md). **Members: start with [docs/labs.md](docs/labs.md)**. It explains how to copy the repo and use the lesson branches and tags. You'll need a free GitHub account.

## Prerequisites: set up your computer

No IT experience needed. Before you start, watch the setup video for your computer.
It installs Git, Python and VS Code, one click at a time.

| Your computer | Video | Length |
|---|---|---|
| Mac | [How to Install Git, Python and Visual Studio Code on Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0) | about 16 min |
| Windows | [How to Install Git, Python and Visual Studio Code on Windows](https://www.youtube.com/watch?v=f091sbQSv7I) | about 28 min |

More setup videos: [youtube.com/@BuildWithEmmanuelN](https://www.youtube.com/@BuildWithEmmanuelN).

## Every command

```bash
make help
```

| Command | What it does |
|---|---|
| `make setup` | Creates `.venv`, installs tools and git hooks, and checks prerequisites |
| `make up` / `make down` | Runs or stops the API locally |
| `make check` | What CI runs for Python: lint, types, tests |
| `make kind-up deploy-local` | A local Kubernetes cluster with the API on it |
| `make chart-render` | Renders both charts for every cloud and tenant (no cluster needed) |
| `make tenant NAME=delta` | Creates a new tenant file, ready for a PR |
| `./scripts/traffic.sh` | Sends steady traffic so the SLO dashboard has data (lesson 11) |
| `./scripts/verify-release.sh OWNER/REPO v1.0.0` | Proves an image was signed by this repo's release workflow |
| `make tf-validate` | Validates all Terraform without any cloud credentials |
| `make teardown CLOUD=aws` | Destroys a cloud environment so it stops costing money |

## What it costs to run

Lessons 01–04 and 08 (on kind) are free. Cloud lessons cost money **while clusters are running**, so tear down after each recording.

| Cloud (dev env as written) | Main cost drivers | Est. per day* |
|---|---|---|
| AWS EKS | control-plane hourly fee, 2× t3.large, 1 NAT gateway | [PLACEHOLDER: measure on your run] |
| Azure AKS | Free-tier control plane, 1–3× D2s_v5, Log Analytics | [PLACEHOLDER: measure on your run] |
| Google GKE | zonal cluster fee (check the free-tier credit), 1–3× e2-standard-2 | [PLACEHOLDER: measure on your run] |

\* Check each cloud's pricing calculator before recording. Every resource carries `owner`, `environment`, `course`, and `managed-by` tags so you can filter the bill.

## Repo layout

```
README.md            the finished thing first
docs/                architecture, ADRs, lessons, runbooks, recording guide
services/api/        the Harbor API (FastAPI): the cargo every harbor carries
tenants/             one YAML file per tenant (onboard by PR)
deploy/charts/       harbor-api chart + tenant chart
deploy/ark/          ARK notes and samples (MCPServer, Team, Query)
deploy/gitops/       Argo CD Application + tenants ApplicationSet
deploy/external-secrets/  model keys from the cloud secret manager + tenant guardrail
deploy/observability/     Prometheus, SLO alerts, tenant cost, OTel (prompt redaction)
deploy/kind/         the practice harbor
infra/modules/       eks · aks · gke
infra/envs/          aws-dev · azure-dev · gcp-dev (remote state, tags)
tests/               unit + integration
scripts/             prereqs, smoke test, new tenant, teardown
.github/             CI, security, release, deploy, CODEOWNERS, templates
```

## Read next

- [Architecture](docs/ARCHITECTURE.md): the picture, the trust boundaries, and why
- [ADRs](docs/adr/): every decision, with the trade-off named
- [Course world](docs/course-world.md): every block's three names
- [SECURITY.md](SECURITY.md)

Every ID, account, address, and endpoint in this repo is synthetic. Numbers marked * are practice numbers until they're measured.

## License and attribution

This course is open source under the [MIT License](LICENSE). You are free to use, copy, and adapt this code in your own projects and at work, as long as you keep the copyright and license notice.

**Agent Platform Course** by **Transformed 2 Succeed (T2S)**, taught by **Emmanuel Naweji**, Ph.D. Researcher in applied Agentic AI and Robotics for highly regulated environments.

If this course helped you, a credit like this in your project's README is appreciated:

> Based on the Agent Platform Course by Transformed 2 Succeed (T2S), taught by Emmanuel Naweji.
