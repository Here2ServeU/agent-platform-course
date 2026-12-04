# The control tower (lesson 11)

What you install, in order, on the cluster you kept for lessons 08–12.
Pin each chart version you dry-run with (`helm search repo <chart> --versions`) and
write it here before recording.

| Piece | File | What it does |
|---|---|---|
| kube-prometheus-stack | `kube-prometheus-stack-values.yaml` | Prometheus, Alertmanager, Grafana, kube-state-metrics |
| SLO + burn-rate alerts | `slo-rules.yaml` | 99.5%* SLO for the Harbor API; `HarborApiErrorBudgetBurn` (page) and `...Slow` (ticket) |
| Tenant cost | `tenant-cost-rules.yaml` | CPU and memory per `platform.course/tenant` |
| Dashboard | `dashboard.yaml` | SLO, latency, error budget, cost per tenant |
| OTel Collector | `otel-collector-values.yaml` | receives traces; deletes prompt/answer attributes and masks secrets |

\* practice number. A real SLO comes from what users need.

## Install

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm repo update

kubectl create namespace monitoring
kubectl -n monitoring create secret generic grafana-admin \
  --from-literal=admin-user=admin \
  --from-literal=admin-password="$(openssl rand -base64 18)"

helm upgrade --install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  -n monitoring -f deploy/observability/kube-prometheus-stack-values.yaml --wait

helm upgrade --install otel-collector open-telemetry/opentelemetry-collector \
  -n monitoring -f deploy/observability/otel-collector-values.yaml --wait

kubectl apply -f deploy/observability/slo-rules.yaml \
              -f deploy/observability/tenant-cost-rules.yaml \
              -f deploy/observability/dashboard.yaml

# Let Prometheus scrape the Harbor API
helm upgrade harbor-api deploy/charts/harbor-api -n harbor --reuse-values \
  --set serviceMonitor.enabled=true
```

## The demo: break it, watch the alarm, fix it

```bash
kubectl -n harbor port-forward svc/harbor-api 8080:80 &
./scripts/traffic.sh http://localhost:8080 5 &          # steady traffic

# Break it: half of all requests fail
helm upgrade harbor-api deploy/charts/harbor-api -n harbor --reuse-values --set chaos.errorRate=0.5

kubectl -n monitoring port-forward svc/kube-prometheus-stack-grafana 3000:80 &
# Grafana → "Agent Platform — Harbor API SLO and tenant cost"
```

With 50% errors, `HarborApiErrorBudgetBurn` goes **Pending** after about 10 minutes
(the 1-hour window has to pass 7.2%) and **Firing** 2 minutes later. Record that wait
as a cutaway. Then follow `docs/runbooks/api-high-error-rate.md`:

```bash
helm rollback harbor-api -n harbor       # or: --set chaos.errorRate=0
```

## Who can talk to the collector

Tenant namespaces deny all traffic by default. The tenant chart allows egress to the
`monitoring` namespace on OTLP ports 4317/4318 only (`network.telemetryNamespace`).

## Not built yet (by design)

- **Model tokens per tenant.** Which metric exists depends on your pinned ARK version
  or model gateway. Check before recording, then add the rule in `tenant-cost-rules.yaml`.
- **A trace backend.** The collector prints to its own log (`debug` exporter). Add Tempo
  or your cloud's trace service when you need search.
