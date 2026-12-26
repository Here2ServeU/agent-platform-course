# Glossary

| Real word | Plain words | In the harbor | Lesson |
|---|---|---|:-:|
| **container image** | our app and everything it needs | the cargo | 1 |
| **image tag** (`harbor-api:local`) | where it came from and which version | the label on the box | 1 |
| **environment variables** | settings handed in at the dock | the shipping manifest | 1 |
| **health and readiness endpoints** | "is it alive? is it ready?" | the dock worker's checklist | 1 |
| **CI job** | checks run automatically | the inspector | 2 |
| **ruff lint/format** | code style | the seal check | 2 |
| **mypy type check** | the right kinds of values | the weight check | 2 |
| **pytest unit + integration** | does it actually work | the test drive | 2 |
| **Kubernetes cluster** | machines that run containers for you | the harbor | 3 |
| **Deployment, replicas: 2** | two copies of the app | a berth with two cranes | 3 |
| **Service** | one stable address | the harbor's phone number | 3 |
| **Helm chart + values files** | one package, many settings | the recipe card | 3 |
| **Terraform** | infrastructure written as code | the blueprint | 4 |
| **remote state (S3 / Azure Blob / GCS)** | the one true record | the master copy in the safe | 4 |
| **state locking** | no two builds collide | one crew at a time | 4 |
| **tags / labels** | who pays for what | the owner's name on every crate | 4 |
| **EKS control plane** | AWS runs the control plane | the port authority | 5 |
| **managed node group** | the machines that run pods | the docks | 5 |
| **IRSA / EKS Pod Identity** | pods get AWS permissions without keys | the gate badge | 5 |
| **VPC CNI NetworkPolicy** | which pods may talk | the fence | 5 |
| **Entra ID + Azure RBAC, local accounts off** | people log in with company accounts | the ID desk | 6 |
| **Cilium NetworkPolicy** | which pods may talk | the fence | 6 |
| **Workload Identity** | pods get Azure permissions without keys | the gate badge | 6 |
| **auto-upgrade channel + maintenance window** | upgrades happen at a quiet time | the weekly maintenance window | 6 |
| **Dataplane V2 (NetworkPolicy built in)** | which pods may talk | the fence | 7 |
| **Workload Identity Federation** | pods get Google permissions without keys | the gate badge | 7 |
| **least-privilege node service account** | nodes get only the rights they need | the dock workers' own badge | 7 |
| **release channel** | Google keeps versions current | the update schedule | 7 |
| **namespace `tenant-<name>`** | one tenant's private space | the slip | 8 |
| **ResourceQuota + LimitRange** | how much CPU and memory they may use | the size limit | 8 |
| **RoleBinding to admin/edit/view groups** | who may change what | the key | 8 |
| **default-deny NetworkPolicy** | no traffic in or out unless allowed | the fence | 8 |
| **Pod Security Admission: restricted** | no root, no privileged pods | the house rules | 8 |
| **ARK `Model` + secret from External Secrets** | which LLM, with which key | the radio | 9 |
| **ARK `Agent`** | a prompt, a model, and tools | a crew member | 9 |
| **ARK `MCPServer`** | tools served over MCP | the toolshed | 9 |
| **ARK `Team`** | agents taking turns | a work crew | 9 |
| **ARK `Query`** | one question, one answer | a work order | 9 |
| **GitOps** | Git is the source of truth | the logbook | 10 |
| **Argo CD** | watches Git and makes the cluster match | the harbor master | 10 |
| **ApplicationSet git-files generator** | one app per tenant file | one line per boat | 10 |
| **selfHeal + prune** | undo manual changes | moving the boat back | 10 |
| **metrics (Prometheus)** | numbers over time | the radar | 11 |
| **traces (OpenTelemetry)** | one request across services | the flight path | 11 |
| **SLO (99.5%* of requests succeed)** | how good is good enough | the promise | 11 |
| **multi-window burn-rate alert** | we're using up the error budget too fast | the early alarm | 11 |
| **token and CPU cost by tenant label** | what each tenant costs | the fuel bill per airline | 11 |
| **SBOM (SPDX)** | every library inside the image | the packing list | 12 |
| **cosign keyless signature** | proof of who built it | the wax seal | 12 |
| **Trivy / CodeQL scans** | known holes in the cargo | the X-ray | 12 |
| **OIDC to AWS, Azure, and Google Cloud** | the pipeline proves who it is each time | a one-day pass instead of a key | 12 |
