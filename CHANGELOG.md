# Changelog

All notable changes are recorded here. Format: [Keep a Changelog](https://keepachangelog.com/); versions: [SemVer](https://semver.org/).

## [Unreleased]
### Added
- Lesson 11: `deploy/observability/` (kube-prometheus-stack values, 99.5%* SLO with multi-window burn-rate alerts, tenant cost rules, Grafana dashboard, OTel Collector with prompt redaction), `CHAOS_ERROR_RATE` fault switch, ServiceMonitor, `scripts/traffic.sh`.
- Lesson 09: External Secrets option for tenant model keys, per-cloud ClusterSecretStores, and a ValidatingAdmissionPolicy so a tenant can only read its own keys.
- Lesson 12: `docs/oidc-setup.md` (AWS, Azure, Google Cloud) and `scripts/verify-release.sh`.
- Lesson refs: `docs/lessons/manifest.txt` + `scripts/build-lesson-history.py` (start branches and tags per lesson).
### Fixed
- `make chart-render` / `tf-validate` now fail on the first broken chart or module (loops used to hide mid-loop failures), and skip folders that don't exist yet at early tags.
- Security checks: Trivy tag, CodeQL gating, patched Starlette, Debian updates in the image, required API allow-lists on all three clusters.
- Course skeleton: Harbor API, harbor-api and tenant Helm charts, ARK samples, Terraform for EKS/AKS/GKE, CI/security/release/deploy workflows, 12 lessons (01 full, 02–12 outlines), ADRs 0001–0008, runbooks.
