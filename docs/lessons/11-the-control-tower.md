# Lesson 11 — The control tower: traces, metrics, one SLO, and cost per tenant

**Tag:** `v0.11.0` · **Time:** 30–45 minutes · **Map:** 11 of 12 blocks built
**Status:** OUTLINE: steps and expected output get finalized when this lesson is recorded.

> Goal: add **the control tower** (we see every ship and hear the alarm before a crash).

---

## 1. SEE IT

A Grafana dashboard: requests, errors, latency, and tokens per tenant. An SLO burn-rate alert fires when you break the app on purpose.

---

## 2. UNDERSTAND IT

**Concrete.** Air traffic control doesn't watch every plane by eye. Radar shows the picture, and an alarm sounds early enough to act.

**Picture.**

```
app + ARK ──OTel──► collector (redacts prompts) ──► Prometheus/Grafana ──► SLO 99.5%* ──► burn-rate alert ──► runbook
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the radar | numbers over time | **metrics (Prometheus)** |
| the flight path | one request across services | **traces (OpenTelemetry)** |
| the promise | how good is good enough | **SLO (99.5%* of requests succeed)** |
| the early alarm | we're using up the error budget too fast | **multi-window burn-rate alert** |
| the fuel bill per airline | what each tenant costs | **token and CPU cost by tenant label** |

---

## 3. BUILD IT

**I do → we do → you do.** Start from `git switch lesson-11-start`.

1. Install the stack and the collector, exactly as in `deploy/observability/README.md`
2. Turn on scraping: `helm upgrade harbor-api … --set serviceMonitor.enabled=true`
3. Apply `slo-rules.yaml`, `tenant-cost-rules.yaml`, and `dashboard.yaml`
4. Start `./scripts/traffic.sh`, then break it: `--set chaos.errorRate=0.5`
5. Watch `HarborApiErrorBudgetBurn` fire (about 12 minutes, so cut away), then follow `docs/runbooks/api-high-error-rate.md` and `helm rollback`

---

## 4. CHECK IT

```
The alert `HarborApiErrorBudgetBurn` goes from Pending to Firing, then resolves after the fix
```

Compare with the answer: `git diff lesson-11-start..v0.11.0`

### Stuck?

| You see | Fix |
|---|---|
| No data in Grafana | The ServiceMonitor's labels don't match the Prometheus selector. Check `release:` labels. |
| Prompts show up in traces | The redaction processor isn't in the pipeline. Check the collector config order. |

---

## 5. REMEMBER IT

**Recall question:** *What's the difference between an SLO and an alert?*

**On the map:** **the control tower** lights up (OpenTelemetry + Prometheus + Grafana + SLO alerts).

---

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
