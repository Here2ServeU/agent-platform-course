# Runbook — HarborApiErrorBudgetBurn

**Alert meaning:** the Harbor API is failing requests fast enough to use up its error budget early (SLO: 99.5%* of requests succeed over 30 days).

## 1. Confirm (2 minutes)
```bash
kubectl -n harbor get pods
kubectl -n harbor logs deploy/harbor-api --since=10m | grep '"status": 5'
```

## 2. Most likely causes
| Sign | Likely cause | Fix |
|---|---|---|
| Errors started right after a deploy | bad release | `helm rollback harbor-api` (or revert the commit; Argo CD syncs it) |
| Pods restarting (`CrashLoopBackOff`) | config or memory | `kubectl describe pod`; check limits and env vars |
| Only one zone or node affected | node problem | `kubectl cordon <node>`; let the PDB keep capacity |

## 3. Verify
The burn-rate alert resolves, and `./scripts/smoke.sh <url>` shows two ✔.

## 4. After
Write a short blameless note in `docs/incidents/` covering what happened, how we noticed, and the one change that prevents a repeat.
