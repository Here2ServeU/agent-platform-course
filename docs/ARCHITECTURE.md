# Architecture

**Core idea:** one platform design, applied to three clouds. Each cluster hosts many isolated tenants, and each tenant runs its own AI agents on ARK. Git is the only way anything changes.

## The picture

```mermaid
flowchart TB
  dev["Platform engineer / tenant team"] -->|pull request| gh["GitHub<br/>CI · scans · CODEOWNERS"]
  gh -->|signed image| reg["GHCR"]
  gh -->|OIDC, no keys| tf["Terraform<br/>remote state + lock"]
  tf --> eks & aks & gke

  subgraph eks["EKS (AWS)"]
    direction TB
    argo1["Argo CD"] --> t1["tenant-alpha<br/>quota · RBAC · deny-all"]
    argo1 --> t2["tenant-bravo"]
    ark1["ARK controller<br/>(ark-system)"] --> t1 & t2
  end
  subgraph aks["AKS (Azure)"]
    argo2["Argo CD"] --> t3["tenant-*"]
  end
  subgraph gke["GKE (Google Cloud)"]
    argo3["Argo CD"] --> t4["tenant-*"]
  end

  t1 -->|HTTPS 443 only| llm["Model gateway / LLM provider"]
  obs["OTel Collector → Prometheus/Grafana<br/>(prompts redacted)"] -.-> eks & aks & gke
```

## Trust boundaries

| Boundary | What crosses it | Control |
|---|---|---|
| Internet → cluster API | `kubectl`, Terraform | authorized IP ranges; cloud IAM (EKS access entries · Entra ID + Azure RBAC · Google IAM) |
| GitHub → cloud | deploys | OIDC federation, scoped per environment; no stored keys |
| Tenant → tenant | nothing by default | namespace, RBAC, default-deny NetworkPolicy, Pod Security `restricted` |
| Tenant → model provider | prompts and answers | egress only on 443 to approved CIDRs; key from External Secrets; prompts redacted in telemetry |
| Pod → cloud APIs | storage, secrets | workload identity per tenant service account (IRSA/Pod Identity · Entra Workload ID · GKE WI) |

## Same design, three clouds

| Concern | EKS | AKS | GKE |
|---|---|---|---|
| Control plane | managed | managed (Free tier for dev) | managed (zonal for dev) |
| NetworkPolicy enforcement | VPC CNI network policy | Azure CNI Overlay + Cilium | Dataplane V2 |
| Human auth | IAM + access entries | Entra ID + Azure RBAC | Google IAM |
| Pod → cloud identity | IRSA / Pod Identity | Workload Identity | Workload Identity Federation |
| State backend | S3 (`use_lockfile`) | Azure Blob (lease) | GCS |

## What isn't here yet (by design)

Each lesson adds its files with its tag (see `docs/labs.md`), so the repo at any tag runs on its own. Model tokens per tenant and a trace backend are left for after you pin the ARK version (see `deploy/observability/README.md`). Production hardening beyond the course (multi-region, private clusters with bastions, policy engines like Kyverno or Gatekeeper) is listed in [ADR 0008](adr/0008-scope.md).
