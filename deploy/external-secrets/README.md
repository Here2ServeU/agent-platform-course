# Model keys from the cloud's secret manager (lesson 09)

On camera in lesson 09 you can create the tenant's `model-credentials` Secret by hand.
In a real platform, keys live in the cloud's secret manager, and External Secrets copies
each one into the right tenant namespace. Nothing secret is ever in Git.

```
cloud secret manager ──(workload identity, no keys)──► External Secrets ──► Secret in tenant-<name>
   agent-platform-tenant-alpha-model-api-key                                  model-credentials / api-key
```

## Install (once per cluster)

```bash
helm repo add external-secrets https://charts.external-secrets.io
helm upgrade --install external-secrets external-secrets/external-secrets \
  -n external-secrets --create-namespace --wait
# Give its service account a cloud identity (IRSA / Workload ID / GKE WI) — see the
# comment at the top of your cloud's store file for the exact permission.
kubectl apply -f deploy/external-secrets/clustersecretstore-<aws|azure|gcp>.yaml
kubectl apply -f deploy/external-secrets/tenant-key-policy.yaml
```

## Per tenant

1. Store the key in the cloud as `agent-platform-tenant-<name>-model-api-key`
   (hyphens only: Azure Key Vault and Google Secret Manager do not allow `/`).
2. In `tenants/<name>.yaml`, set `ark.model.apiKeySecret.externalSecret.enabled: true`.
3. Merge the PR. GitOps creates the ExternalSecret, and External Secrets creates the Secret.

## The guardrail, and why it matters

One shared store can read every tenant's key. Tenant developers have `edit` in their
namespace, which can include ExternalSecrets. Without a rule, tenant-alpha could ask for
`agent-platform-tenant-bravo-model-api-key`. `tenant-key-policy.yaml` rejects any
ExternalSecret in a tenant namespace that reads a key without that tenant's own prefix,
and it blocks `dataFrom` (which can pull many keys at once).

Prove it in class:

```bash
kubectl -n tenant-alpha apply -f - <<'YAML'
apiVersion: external-secrets.io/v1
kind: ExternalSecret
metadata: { name: steal }
spec:
  secretStoreRef: { kind: ClusterSecretStore, name: platform-secrets }
  target: { name: steal }
  data:
    - secretKey: k
      remoteRef: { key: agent-platform-tenant-bravo-model-api-key }
YAML
# → denied: A tenant may only read its own keys: agent-platform-tenant-alpha-*
```

Stronger option for regulated tenants: one namespaced SecretStore per tenant, each with
its own cloud identity that can read only that tenant's keys.
