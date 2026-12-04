# Keyless deploys: GitHub → AWS, Azure, Google Cloud (lesson 12)

`deploy.yml` never holds a cloud key. Each run asks GitHub for a short-lived OIDC token,
and the cloud trades it for temporary credentials **only if** the token says it came from
this repo **and** this GitHub environment. That `sub` claim is the whole security model:

```
repo:OWNER/REPO:environment:aws-dev      ← only jobs in the aws-dev environment
```

Do this setup **before** recording. It's slow to debug live.
Replace `OWNER/REPO` with your repo (after moving it to an organization, use the new owner).

## 0. GitHub environments (once)

Repo → Settings → Environments → create `aws-dev`, `azure-dev`, `gcp-dev`.
On each: add yourself as a **required reviewer**, then add these **environment variables**:

| Variable | Value |
|---|---|
| `TF_BACKEND_HCL` | the contents of that env's `backend.hcl` |
| `TF_VARS` | the contents of that env's `terraform.tfvars` |
| plus the cloud's variables below | |

## 1. AWS (role trust)

```bash
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)

# Once per account: trust GitHub's token issuer
aws iam create-open-id-connect-provider \
  --url https://token.actions.githubusercontent.com \
  --client-id-list sts.amazonaws.com

cat > trust.json <<JSON
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": { "Federated": "arn:aws:iam::${ACCOUNT_ID}:oidc-provider/token.actions.githubusercontent.com" },
    "Action": "sts:AssumeRoleWithWebIdentity",
    "Condition": { "StringEquals": {
      "token.actions.githubusercontent.com:aud": "sts.amazonaws.com",
      "token.actions.githubusercontent.com:sub": "repo:OWNER/REPO:environment:aws-dev"
    } }
  }]
}
JSON

aws iam create-role --role-name agent-platform-deploy-dev \
  --assume-role-policy-document file://trust.json
```

Attach permissions to that role. In a **course sandbox account**, `AdministratorAccess`
keeps lesson 12 short; say on camera that production scopes this down to what Terraform
manages plus the state bucket.

Environment variables on `aws-dev`: `AWS_DEPLOY_ROLE_ARN` = the role's ARN, `AWS_REGION` = `us-east-1`.

## 2. Azure (federated credential)

```bash
SUB=$(az account show --query id -o tsv)
TENANT=$(az account show --query tenantId -o tsv)
APP_ID=$(az ad app create --display-name agent-platform-deploy-dev --query appId -o tsv)
az ad sp create --id "$APP_ID"

az ad app federated-credential create --id "$APP_ID" --parameters '{
  "name": "github-azure-dev",
  "issuer": "https://token.actions.githubusercontent.com",
  "subject": "repo:OWNER/REPO:environment:azure-dev",
  "audiences": ["api://AzureADTokenExchange"]
}'

# Course sandbox subscription: Contributor + RBAC admin so Terraform can create the cluster.
az role assignment create --assignee "$APP_ID" --role Contributor --scope "/subscriptions/$SUB"
# Terraform state uses Entra auth (use_azuread_auth = true):
az role assignment create --assignee "$APP_ID" --role "Storage Blob Data Contributor" \
  --scope "<resource ID of the tfstate storage account>"
```

Environment variables on `azure-dev`: `AZURE_CLIENT_ID` = `$APP_ID`, `AZURE_TENANT_ID` = `$TENANT`,
`AZURE_SUBSCRIPTION_ID` = `$SUB`.

## 3. Google Cloud (workload identity federation)

```bash
PROJECT=<project-id>
PROJECT_NUMBER=$(gcloud projects describe "$PROJECT" --format='value(projectNumber)')

gcloud iam workload-identity-pools create github --project="$PROJECT" \
  --location=global --display-name="GitHub Actions"

gcloud iam workload-identity-pools providers create-oidc github-repo --project="$PROJECT" \
  --location=global --workload-identity-pool=github \
  --issuer-uri=https://token.actions.githubusercontent.com \
  --attribute-mapping="google.subject=assertion.sub,attribute.repository=assertion.repository" \
  --attribute-condition="assertion.repository=='OWNER/REPO'"

gcloud iam service-accounts create agent-platform-deploy --project="$PROJECT"
SA="agent-platform-deploy@${PROJECT}.iam.gserviceaccount.com"

# Only the gcp-dev environment of this repo may act as the deploy service account
gcloud iam service-accounts add-iam-policy-binding "$SA" --project="$PROJECT" \
  --role=roles/iam.workloadIdentityUser \
  --member="principal://iam.googleapis.com/projects/${PROJECT_NUMBER}/locations/global/workloadIdentityPools/github/subject/repo:OWNER/REPO:environment:gcp-dev"
```

Grant `$SA` what Terraform needs. In a **course sandbox project**, `roles/editor` plus
`roles/resourcemanager.projectIamAdmin` and `roles/storage.admin` on the state bucket
keeps it short; production scopes it down.

Environment variables on `gcp-dev`:
`GCP_WIF_PROVIDER` = `projects/<PROJECT_NUMBER>/locations/global/workloadIdentityPools/github/providers/github-repo`,
`GCP_DEPLOY_SA` = `$SA`.

## 4. Prove it

Actions → **deploy** → Run workflow → cloud `gcp`, action `plan`.
The run pauses for your approval (required reviewer), logs in with no stored key, and shows a plan.

### Stuck?

| You see | Fix |
|---|---|
| `Not authorized to perform sts:AssumeRoleWithWebIdentity` | The `sub` in the trust policy doesn't match. The job must run in the `aws-dev` environment, and `OWNER/REPO` must match exactly (case too). |
| `AADSTS700213: No matching federated identity record found` | The federated credential's `subject` doesn't match `repo:OWNER/REPO:environment:azure-dev`. |
| `Permission 'iam.serviceAccounts.getAccessToken' denied` | The `workloadIdentityUser` binding's member is wrong, or the provider's attribute condition doesn't match your repo. |
