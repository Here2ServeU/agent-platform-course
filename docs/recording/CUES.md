# Recording cues and build-along sheets

For the instructor. The lesson pages hold student material only.

## Lesson 1: The Cargo (Containers)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.1.0`: the API runs locally in one command |
| Block added | the cargo / our app in a box / container image |
| Where it lives | the dock · `services/api/` |
| You-do checklist | 1) `make setup` 2) `make up` 3) `curl …/whereami` 4) change `CLUSTER_NAME` 5) `make up` again |
| Checkpoint | `./scripts/smoke.sh` → two ✔ and the JSON |
| Stuck? cards | port 8080 in use · Docker not running |
| Recall question | Why environment variables instead of code? |
| Tiny next step | Run `make help` and read the list of commands (2 minutes) |

### Recording cues

- **30-second demo moment:** `curl …/whereami` showing `"cloud":"local"`, then a cut to the lesson 07 clip showing `"cloud":"gcp"`.
- Keep the terminal font at 18 pt or larger, and keep the map in the corner of the screen.

## Lesson 2: The Inspection Station (Tests and CI)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.2.0`: The inspection station |
| Block added | the inspection station / every box is checked before it ships / CI pipeline (GitHub Actions) |
| Where it lives | the gate · `.github/workflows/ci.yml`, `tests/` |
| You-do checklist | 1) Read tests/unit/test_api.py and run make test 2) Break whereami() on purpose and watch make test fail 3) Push a branch, open a PR, and watch ci run 4) Turn on branch protection: require ci and one review 5) Fix the bug and merge with a squash commit |
| Checkpoint | `make check   →   ✅ lint  ✅ types  ✅ tests` |
| Stuck? cards | `ModuleNotFoundError: No module named 'app'` · CI is green locally but red on GitHub |
| Recall question | What three checks does `make check` run, and which one caught your bug? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** A red ✘ on a PR turning green after a one-line fix.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 3: The Practice Harbor (kind and Helm)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.3.0`: The practice harbor |
| Block added | the practice harbor / a free harbor that runs on your laptop / kind cluster + Helm chart |
| Where it lives | the training dock · `deploy/kind/`, `deploy/charts/harbor-api/` |
| You-do checklist | 1) make kind-up 2) make deploy-local 3) kubectl get pods,svc 4) kubectl port-forward svc/harbor-api 8080:80 then ./scripts/smoke.sh 5) Delete a pod and watch Kubernetes replace it |
| Checkpoint | `make chart-lint chart-render   →   every line ends in `ok`` |
| Stuck? cards | `ErrImageNeverPull` · `kind: command not found` |
| Recall question | What brought your deleted pod back, and which file asked for it? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** `kubectl delete pod …`, then a new pod appears within seconds.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 4: The Blueprint Office (Terraform)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.4.0`: The blueprint office |
| Block added | the blueprint office / we draw the harbor before we build it / Terraform modules + remote state |
| Where it lives | the architect's office · `infra/modules/`, `infra/envs/` |
| You-do checklist | 1) Read infra/modules/eks/main.tf top to bottom 2) Create a state bucket for your cloud and copy backend.hcl.example 3) terraform init -backend-config=backend.hcl 4) terraform plan and read it out loud: what will be created? 5) RECAP: name every block on the map before it's revealed |
| Checkpoint | `make tf-fmt tf-validate   →   `Success! The configuration is valid.` ×6` |
| Stuck? cards | `Error: Backend initialization required` · `Unsupported argument` in a module |
| Recall question | Why do we lock the state file, and what would happen without a lock? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** One `terraform plan` that lists a whole cluster before it exists.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 5: The AWS Harbor (EKS)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.5.0`: Harbor on AWS |
| Block added | the AWS harbor / the same harbor, rented from AWS / Amazon EKS |
| Where it lives | harbor #1 · `infra/envs/aws-dev/`, `values-eks.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars with your IP 2) terraform apply in infra/envs/aws-dev 3) Run the kubeconfig_command output 4) helm upgrade --install harbor-api deploy/charts/harbor-api -f deploy/charts/harbor-api/values-eks.yaml with your image 5) Port-forward and run ./scripts/smoke.sh |
| Checkpoint | `kubectl get nodes   →   2 nodes `Ready`; whereami says `aws`` |
| Stuck? cards | `You must be logged in to the server (Unauthorized)` · Nodes never join the cluster |
| Recall question | Which part of EKS does AWS run, and which part do you run? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Split screen: laptop says `local`, EKS says `aws`. Same image digest.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 6: The Azure Harbor (AKS)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.6.0`: Harbor on Azure |
| Block added | the Azure harbor / the same harbor, rented from Azure / Azure Kubernetes Service |
| Where it lives | harbor #2 · `infra/envs/azure-dev/`, `values-aks.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars 2) terraform apply in infra/envs/azure-dev 3) az aks get-credentials … then kubelogin convert-kubeconfig -l azurecli 4) Helm install with values-aks.yaml 5) Smoke test, then compare the EKS and AKS Terraform side by side |
| Checkpoint | `kubectl get nodes   →   nodes `Ready`; whereami says `azure`` |
| Stuck? cards | `kubelogin is not installed` · `Forbidden` with your own account |
| Recall question | Name two things AKS gives you that you had to add yourself on EKS, and one that went the other way. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Three terminals, three clouds, the same JSON.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 7: The Google Harbor (GKE)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.7.0`: Harbor on Google Cloud |
| Block added | the Google harbor / the same harbor, rented from Google / Google Kubernetes Engine |
| Where it lives | harbor #3 · `infra/envs/gcp-dev/`, `values-gke.yaml` |
| You-do checklist | 1) Fill in terraform.tfvars 2) terraform apply in infra/envs/gcp-dev 3) Run the kubeconfig_command output 4) Helm install with values-gke.yaml 5) Smoke test, then run make teardown CLOUD=… on any cloud you're done with |
| Checkpoint | `kubectl get nodes   →   nodes `Ready`; whereami says `gcp`` |
| Stuck? cards | `googleapi: Error 403: Kubernetes Engine API has not been used` · `gke-gcloud-auth-plugin not found` |
| Recall question | What's the same on all three clouds, and what's different? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** The three-cloud montage: `local` → `aws` → `azure` → `gcp`.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 8: The Berths (Many Tenants)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.8.0`: The berths |
| Block added | the berths / each customer gets their own fenced space / tenant namespace: quota, limits, RBAC, NetworkPolicy, identity |
| Where it lives | the berths · `deploy/charts/tenant/`, `tenants/` |
| You-do checklist | 1) make chart-render and read the output for tenants/alpha.yaml 2) helm install alpha deploy/charts/tenant -f tenants/alpha.yaml 3) Run a test pod in alpha and try to reach a pod in bravo 4) Try to run a root pod in alpha 5) make tenant NAME=delta, then open a PR. RECAP: name every block on the map |
| Checkpoint | `kubectl get ns -l app.kubernetes.io/part-of=agent-platform   →   3 tenant namespaces` |
| Stuck? cards | A cross-tenant call still works on kind · `values don't meet the specifications of the schema` |
| Recall question | Name the five things every tenant gets, and the one file that asks for them. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** `curl` from alpha to bravo times out, while alpha to alpha works.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 9: The Crew (AI Agents with ARK)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.9.0`: The crew |
| Block added | the crew / each tenant gets its own AI helpers / ARK: Model, Agent, MCPServer, Team, Query |
| Where it lives | inside each berth · `deploy/ark/`, `deploy/charts/tenant/templates/ark.yaml` |
| You-do checklist | 1) Install the ARK release you pinned in ADR 0007 2) Create the model-credentials secret in tenant-alpha by hand 3) Set ark.enabled: true for alpha and upgrade the release 4) Apply samples/query.yaml and read the answer 5) Show that alpha's agent can't use bravo's model or secret |
| Checkpoint | `kubectl -n tenant-alpha get agents,models,queries   →   `helper`, `default`, `hello-harbor` (status: done)` |
| Stuck? cards | `no matches for kind "Agent"` · The Query hangs, then errors |
| Recall question | Which ARK resource is the work order, and where does its answer appear? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Type a question as YAML, apply it, and the answer appears. Then show the same thing on a second cloud.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 10: The Harbor Master's Logbook (GitOps)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.10.0`: The harbor master's logbook |
| Block added | the harbor master's logbook / what's written in the book is what's in the harbor / Argo CD ApplicationSet |
| Where it lives | the harbor master's office · `deploy/gitops/` |
| You-do checklist | 1) Install Argo CD on one cluster 2) Edit applicationset-tenants.yaml 3) Watch alpha, bravo, and charlie appear as Applications 4) Delete a quota by hand and watch Argo CD put it back 5) Merge the delta PR and watch it roll out, then repeat on a second cloud |
| Checkpoint | `argocd app list   →   tenant-alpha, tenant-bravo, tenant-charlie, tenant-delta: Synced, Healthy` |
| Stuck? cards | `repository not accessible` · App shows `OutOfSync` forever |
| Recall question | Why is a pull request safer than `kubectl apply` for onboarding a tenant? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Merge button pressed, then a new tenant appears on three clouds.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 11: The Control Tower (Metrics, SLOs and Cost)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.11.0`: The control tower |
| Block added | the control tower / we see every ship and hear the alarm before a crash / OpenTelemetry + Prometheus + Grafana + SLO alerts |
| Where it lives | the tower · `deploy/observability/`, `scripts/traffic.sh` |
| You-do checklist | 1) Install the stack and the collector, exactly as in deploy/observability/README.md 2) Turn on scraping: helm upgrade harbor-api … --set serviceMonitor.enabled=true 3) Apply slo-rules.yaml, tenant-cost-rules.yaml, and dashboard.yaml 4) Start ./scripts/traffic.sh, then break it: --set chaos.errorRate=0.5 5) Watch HarborApiErrorBudgetBurn fire |
| Checkpoint | `The alert `HarborApiErrorBudgetBurn` goes from Pending to Firing, then resolves after the fix` |
| Stuck? cards | No data in Grafana · Prompts show up in traces |
| Recall question | What's the difference between an SLO and an alert? |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** An alert fires live, then the runbook fixes it in under two minutes*.
- Numbers marked * are practice numbers until measured on your own run.

## Lesson 12: The Customs Seal (Signed Releases)

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v1.0.0`: Sealed and signed |
| Block added | the customs seal / you can prove what's in every box and who packed it / OIDC deploys, SBOM, signed images, scans |
| Where it lives | customs · `.github/workflows/release.yml`, `deploy.yml`, `security.yml` |
| You-do checklist | 1) Set up OIDC trust for GitHub on each cloud, following docs/oidc-setup.md 2) Add the repo variables deploy.yml reads 3) Tag v1.0.0 and watch release run 4) ./scripts/verify-release.sh OWNER/REPO v1.0.0 5) FINAL RECAP: light the whole map, then make teardown on every cloud |
| Checkpoint | `cosign verify … → `Verified OK`; all CI badges green; whereami on three clouds` |
| Stuck? cards | `Not authorized to perform sts:AssumeRoleWithWebIdentity` · Trivy fails the build on a base-image CVE |
| Recall question | Name every block on the map, using all three of its names. |
| Tiny next step | Re-read the map and say this block's three names out loud (1 minute) |

### Recording cues

- **30-second demo moment:** Three clouds, many tenants, one signed image. "You built this from zero. You are a builder."
- Numbers marked * are practice numbers until measured on your own run.
