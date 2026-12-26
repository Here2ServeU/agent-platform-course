# ARK Agent Platform for AI/ML Systems

**Build one platform where many tenants each get their own AI agents, safely. It runs on Amazon, Azure and Google Cloud from the same box.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S). Plain, everyday words. The first 4 lessons are free on your
own computer.

## Start here

1. Follow **[START-HERE.md](START-HERE.md)**. Watch one setup video, and download the course.
2. See the **[finished harbor](docs/lessons/00-welcome.md)** first.
3. Open **[Lesson 1](docs/lessons/01-the-cargo.md)**. One command starts your first piece.

> **Where the course is today:** Lesson 1 is complete. Lessons 2 to 12 are drafts that you can read and try. Each one is confirmed
> when its video is recorded. See [PROGRESS.md](PROGRESS.md).

## The promise

> By the end, you add a tenant with one file. They get their own space, their own limits and their own AI agents, on any of three
> clouds. You can watch it, fix it, and prove what you shipped.

## The one picture

**The platform is a harbor.** Each lesson lights one block. A **tenant** is one team that shares it.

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

## The journey: 12 lessons

| Lesson | Title | Core idea | Your win |
|:-:|---|---|---|
| 1 | [The Cargo (Containers)](docs/lessons/01-the-cargo.md) | *Pack it once. Run it anywhere.* | One command starts your platform's first piece. |
| 2 | [The Inspection Station (Tests and CI)](docs/lessons/02-the-inspection-station.md) | *No box ships without a check.* | A broken change can't slip through. |
| 3 | [The Practice Harbor (kind and Helm)](docs/lessons/03-the-practice-harbor.md) | *Practice on a free harbor first.* | You run real Kubernetes, for free. |
| 4 | [The Blueprint Office (Terraform)](docs/lessons/04-the-blueprint-office.md) | *Draw it before you build it.* | You can plan a whole cloud before you spend a cent. |
| 5 | [The AWS Harbor (EKS)](docs/lessons/05-harbor-on-aws-eks.md) | *AWS runs the port. You bring the cargo.* | Your box runs on AWS, and you didn't change a line of code. |
| 6 | [The Azure Harbor (AKS)](docs/lessons/06-harbor-on-azure-aks.md) | *A new port. The same box.* | The same box runs on two clouds. |
| 7 | [The Google Harbor (GKE)](docs/lessons/07-harbor-on-google-gke.md) | *Choose a port by price or place, not because you're stuck.* | One box, three clouds, no code changes. |
| 8 | [The Berths (Many Tenants)](docs/lessons/08-the-berths.md) | *Every tenant gets a fence, a limit and a key.* | Many tenants, one platform, and nobody can reach their neighbor. |
| 9 | [The Crew (AI Agents with ARK)](docs/lessons/09-the-crew-ark.md) | *An agent is a prompt, a model and tools, inside a fence.* | Each tenant has its own AI helper, in its own berth. |
| 10 | [The Harbor Master's Logbook (GitOps)](docs/lessons/10-the-harbor-masters-logbook.md) | *If it's in the book, it's in the harbor.* | One merge adds a tenant to every harbor. |
| 11 | [The Control Tower (Metrics, SLOs and Cost)](docs/lessons/11-the-control-tower.md) | *Hear the alarm before the crash.* | You hear about the problem before your users call. |
| 12 | [The Customs Seal (Signed Releases)](docs/lessons/12-sealed-and-signed.md) | *Prove what's in the box, and who packed it.* | You built it from zero. You are a builder. |

Tick each lesson off in [PROGRESS.md](PROGRESS.md). See the [course map](COURSE_MAP.md) for times and costs.

## What you'll have at the end (v1.0)

- **Three clusters** (EKS, AKS, GKE), built with Terraform, with remote state, tags, and a teardown command
- **Many tenants on each cluster.** Each one gets its own namespace, quota, RBAC, default-deny network policy, and workload identity.
- **AI agents per tenant with ARK.** Each tenant has a Model, Agents, MCP tools, Teams, and Queries, kept as reviewed YAML.
- **Tenants onboard by pull request.** One file in `tenants/`, and Argo CD rolls it out to every cluster.
- **A control tower.** OpenTelemetry (prompts redacted), Prometheus, Grafana, one SLO with a burn-rate alert, and cost per tenant.
- **A sealed supply chain.** CI on every PR, scans, an SBOM, signed images, and OIDC deploys with no long-lived keys.

## Check your work

| Command | What it tells you |
|---|---|
| `make setup` | Do you have the tools? |
| `make check` | Is the code clean, and do the tests pass? |
| `./scripts/smoke.sh` | Is your app up, and where does it live? |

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

Lessons 1 to 4, and 8 on the practice harbor, are free. Cloud lessons cost money **while clusters are running**, so tear down after each lesson.

| Cloud (dev env as written) | Main cost drivers | Est. per day* |
|---|---|---|
| AWS EKS | control-plane hourly fee, 2× t3.large, 1 NAT gateway | Not yet measured |
| Azure AKS | Free-tier control plane, 1–3× D2s_v5, Log Analytics | Not yet measured |
| Google GKE | zonal cluster fee (check the free-tier credit), 1–3× e2-standard-2 | Not yet measured |

\* Check each cloud's pricing calculator before you start. Every resource carries `owner`, `environment`, `course`, and `managed-by` tags so you can filter the bill.

## Where this course fits

This is **course 12 of 12**, the last one. Before it:
[Zero to AI/ML Systems Engineering](https://github.com/Here2ServeU/zero-2-ai-systems-engineer).

📚 Get every course at **[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.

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
