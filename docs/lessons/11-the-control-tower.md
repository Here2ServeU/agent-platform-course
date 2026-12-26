# Lesson 11: The Control Tower (Metrics, SLOs and Cost)

30–45 minutes* · cloud steps cost money while they run · version `v0.11.0`

> **Core idea:** Hear the alarm before the crash.

> **Draft lesson.** The steps are ready to read and try. The exact output is confirmed when the video is recorded.

**Before you start:** open your terminal in the course folder, `agent-platform-course`.
**Remember this?** What does Argo CD do when the harbor doesn't match the book? *(It changes it back.)*
Type every command exactly as written, from the course folder.

## The story

Air traffic control doesn't watch every plane by eye. Radar shows the picture, and an alarm sounds early enough to act.

**Your station:** number 11 of 12. You watch from the tower.

```text
pack -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> [TOWER] -> seal
```

**Three steps today:**

1. **See** requests, errors, speed and cost
2. **Promise** a number
3. **Break** it, and follow the runbook

## See it first

A Grafana dashboard: requests, errors, latency, and tokens per tenant. An SLO burn-rate alert fires when you break the app on purpose.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The radar | numbers over time | **metrics (Prometheus)** |
| The promise | how good is good enough | **SLO (99.5%* of requests succeed)** |
| The early alarm | we're using up the error budget too fast | **multi-window burn-rate alert** |

<details>
<summary>More words, for later in this lesson</summary>

- **traces (OpenTelemetry)**: one request across services *(the flight path)*
- **token and CPU cost by tenant label**: what each tenant costs *(the fuel bill per airline)*
</details>

## The picture

```
app + ARK ──OTel──► collector (redacts prompts) ──► Prometheus/Grafana ──► SLO 99.5%* ──► burn-rate alert ──► runbook
```

---

## Build it

**Guess first:** half of the calls will fail. How long until the alarm fires?

1. Install the stack and the collector, exactly as in `deploy/observability/README.md`
2. Turn on scraping: `helm upgrade harbor-api … --set serviceMonitor.enabled=true`
3. Apply `slo-rules.yaml`, `tenant-cost-rules.yaml`, and `dashboard.yaml`
4. Start `./scripts/traffic.sh`, then break it: `--set chaos.errorRate=0.5`
5. Watch `HarborApiErrorBudgetBurn` fire (about 12 minutes*), then follow `docs/runbooks/api-high-error-rate.md` and `helm rollback`

---

## Break it, then fix it

This lesson's lab *is* the break. Start `./scripts/traffic.sh`, then turn on the fault with `--set chaos.errorRate=0.5`.

**You should see** `HarborApiErrorBudgetBurn` go from Pending to Firing. While you wait, look at the health checks. They still say
all is well, because the app is up. **Up isn't the same as working.** Follow the
[runbook](../runbooks/api-high-error-rate.md), and watch the alarm go quiet.

## Lab

**Your job:** break the API, and fix it with the runbook.

Close this page, and do the steps in **Build it** again from memory. Peek only when you must. Tick them off:

- [ ] Install the stack and the collector, exactly as in `deploy/observability/README.md`
- [ ] Turn on scraping: `helm upgrade harbor-api … --set serviceMonitor.enabled=true`
- [ ] Apply `slo-rules.yaml`, `tenant-cost-rules.yaml`, and `dashboard.yaml`
- [ ] Start `./scripts/traffic.sh`, then break it: `--set chaos.errorRate=0.5`
- [ ] Watch `HarborApiErrorBudgetBurn` fire (about 12 minutes*), then follow `docs/runbooks/api-high-error-rate.md` and `helm rollback`

## Checkpoint

**You should see** the alert `HarborApiErrorBudgetBurn` go from Pending to Firing, then go quiet after the fix.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| No data in Grafana | Prometheus isn't looking for this app | The ServiceMonitor's labels don't match the Prometheus selector. Check `release:` labels. |
| Prompts show up in traces | The step that hides prompts isn't switched on | The redaction processor isn't in the pipeline. Check the collector config order. |

## Self-check

1. What's the difference between an SLO and an alert?
2. Why hide prompts in traces?

<details><summary>Answers</summary>

1. An SLO is the promise. The alert says you're about to break it.
2. They may hold someone's private words.
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "An early alarm matters because..."

## Your win

**You hear about the problem before your users call.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

**Did you use a cloud?** Run `make teardown CLOUD=aws` (or `azure`, or `gcp`), so it stops charging you.

Go to **[Lesson 12: The Customs Seal (Signed Releases)](12-sealed-and-signed.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
