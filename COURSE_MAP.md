# Course map

**Course 12 of 12** · 12 lessons

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

| Lesson | Time* | Cost | Three steps |
|---|---|---|---|
| **1 [The Cargo (Containers)](docs/lessons/01-the-cargo.md)** | about 25 minutes | Free | Build the box, and start it. Ask it where it lives. Change a setting, not the code. |
| **2 [The Inspection Station (Tests and CI)](docs/lessons/02-the-inspection-station.md)** | 30–45 minutes | Free | Run the checks on your laptop. Break something, and watch it get caught. Open a pull request, and let the robot check it. |
| **3 [The Practice Harbor (kind and Helm)](docs/lessons/03-the-practice-harbor.md)** | 30–45 minutes | Free | Start a small Kubernetes on your laptop. Install the app with one recipe. Delete a copy, and watch it come back. |
| **4 [The Blueprint Office (Terraform)](docs/lessons/04-the-blueprint-office.md)** | 30–45 minutes | Free | Read a blueprint. Lock the master copy in a safe place. Plan out loud, before you build. |
| **5 [The AWS Harbor (EKS)](docs/lessons/05-harbor-on-aws-eks.md)** | 30–45 minutes | Costs money while it runs | Build the harbor from the blueprint. Send the same box you packed in Lesson 1. Ask it where it lives. |
| **6 [The Azure Harbor (AKS)](docs/lessons/06-harbor-on-azure-aks.md)** | 30–45 minutes | Costs money while it runs | Build the harbor on Azure. Log in with a company account. Send the same box. |
| **7 [The Google Harbor (GKE)](docs/lessons/07-harbor-on-google-gke.md)** | 30–45 minutes | Costs money while it runs | Build the harbor on Google Cloud. Send the same box. Close the harbors you don't need. |
| **8 [The Berths (Many Tenants)](docs/lessons/08-the-berths.md)** | 30–45 minutes | Free on the practice harbor | Create three tenants from three small files. Try to cross a fence. Add a fourth tenant with one command. |
| **9 [The Crew (AI Agents with ARK)](docs/lessons/09-the-crew-ark.md)** | 30–45 minutes | Cloud steps cost money | Give alpha a model and a key. Hire an agent. Send a work order, and read the answer. |
| **10 [The Harbor Master's Logbook (GitOps)](docs/lessons/10-the-harbor-masters-logbook.md)** | 30–45 minutes | Cloud steps cost money | Write it in Git. Watch Argo CD make it real. Change something by hand, and watch it go back. |
| **11 [The Control Tower (Metrics, SLOs and Cost)](docs/lessons/11-the-control-tower.md)** | 30–45 minutes | Cloud steps cost money | See requests, errors, speed and cost. Promise a number. Break it, and follow the runbook. |
| **12 [The Customs Seal (Signed Releases)](docs/lessons/12-sealed-and-signed.md)** | 30–45 minutes | Cloud steps cost money | List what's inside. Sign it. Ship it with a one-day pass, not a key. |

\* Planned times. They're confirmed when each lesson is recorded.

## Every block has three names

Say all three out loud. That's how you remember it, explain it, and search for it at work.

| Lesson | In the harbor | Plain words | Real word |
|:-:|---|---|---|
| 1 | The cargo | our app in a box that runs anywhere | container image |
| 2 | The inspection station | every change is checked before it ships | CI (GitHub Actions) |
| 3 | The practice harbor | a free harbor on your laptop | kind + Helm |
| 4 | The blueprint office | we draw it before we build it | Terraform + remote state |
| 5 | The AWS harbor | a rented harbor at AWS | Amazon EKS |
| 6 | The Azure harbor | a rented harbor at Azure | Azure AKS |
| 7 | The Google harbor | a rented harbor at Google | Google GKE |
| 8 | The berths | each customer's fenced space | tenant namespace + quota + RBAC + NetworkPolicy |
| 9 | The crew | each tenant's AI helpers | ARK Model / Agent / MCPServer / Team / Query |
| 10 | The harbor master's logbook | what's in Git is what runs | GitOps (Argo CD ApplicationSet) |
| 11 | The control tower | see everything, hear the alarm early | OpenTelemetry, Prometheus, SLO alerts |
| 12 | The customs seal | prove what's in every box and who packed it | SBOM, cosign, OIDC deploys |
