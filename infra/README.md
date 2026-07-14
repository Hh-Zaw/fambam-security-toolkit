# infra/ — Training Terraform (Fambam Lab)

This directory contains Terraform that **models the Fambam lab's AWS-shaped sandbox** (LocalStack). It is used by **FB-W09-23** (IaC scanning and cloud config drift).

> **Important:** This Terraform is configured for **LocalStack only** (`http://localhost:4566`). Credentials are training-safe SEEDED values. **Do not `terraform apply` against a real AWS account.**

---

## Resources defined

| Resource | AWS type | Deliberate misconfiguration(s) |
|---|---|---|
| `fambam-static` S3 bucket | `aws_s3_bucket` | Public-read ACL, no versioning, no SSE, no logging, no public-access block |
| `fambam-assets` S3 bucket | `aws_s3_bucket` | Public-read ACL |
| `fambam-deploy-policy` | `aws_iam_policy` | Wildcard `Resource: "*"` |
| `fambam-deploy` IAM user | `aws_iam_user` | Attached to overly-permissive policy |
| `fambam-admin-role` IAM role | `aws_iam_role` | `AdministratorAccess` policy attached |
| `fambam-cron-cleanup` Lambda | `aws_lambda_function` | Admin role, plaintext env var, no KMS, no DLQ, no VPC, no X-Ray |

These misconfigs intentionally mirror what **Prowler** found in **FB-W06-16** — so the tfsec/Checkov output cross-references the Prowler findings you already have.

---

## How to scan (FB-W09-23)

```bash
# Step 1 — tfsec (static scan, no Docker required)
cd infra/
tfsec . --format json --out ../submissions/FB-W09-23/iac-out/tfsec.json

# Step 2 — Checkov (static scan, no Docker required)
checkov -d . --framework terraform \
  --output json \
  --output-file-path ../submissions/FB-W09-23/iac-out/checkov.json

# Step 3 — Drift detection (requires docker compose up -d)
terraform init
terraform plan   # compare declared state to what Prowler found in FB-W06-16
```

## Expected findings (at minimum)

| Tool | Check ID | Severity | Resource |
|---|---|---|---|
| tfsec | `aws-s3-no-public-access-cidr` | HIGH | `fambam_static`, `fambam_assets` |
| tfsec | `aws-s3-no-versioning` | HIGH | `fambam_static`, `fambam_assets` |
| tfsec | `aws-iam-no-policy-wildcards` | CRITICAL | `fambam_deploy_policy` |
| Checkov | `CKV_AWS_20` | HIGH | S3 public ACL |
| Checkov | `CKV_AWS_21` | HIGH | S3 versioning |
| Checkov | `CKV_AWS_40` | HIGH | IAM wildcard Resource |
| Checkov | `CKV_AWS_45` | HIGH | Lambda plaintext env var |
| Checkov | `CKV_AWS_274` | CRITICAL | AdministratorAccess attached |

Cross-link at least 3 of these findings to FB-W05-12, FB-W05-13, FB-W06-15, or FB-W06-16 in your `engagement-notes.md`.
