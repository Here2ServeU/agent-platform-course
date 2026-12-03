# Runbook — Tenant quota exhausted

**Sign:** a tenant's pods stay `Pending`, or are rejected with `exceeded quota`.

1. `kubectl -n tenant-<name> describe resourcequota tenant-quota`
2. If the use is expected, change `tier:` in `tenants/<name>.yaml` through a PR (standard → premium).
3. If it's unexpected (runaway agent, stuck jobs), find the top consumers with `kubectl -n tenant-<name> top pods` and contact the tenant admin group.

Never raise a quota by hand with `kubectl edit`. Argo CD reverts it, and the change has no review.
