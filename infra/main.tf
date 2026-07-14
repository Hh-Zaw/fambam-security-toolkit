# infra/main.tf
#
# Training Terraform for the Fambam lab — used by FB-W09-23 (IaC scanning).
# Models the AWS-shaped sandbox (LocalStack) with DELIBERATE MISCONFIGURATIONS
# so that tfsec and Checkov can surface HIGH/CRITICAL findings for the exercise.
#
# Provider points at LocalStack only — never run against real AWS.
# Credentials are training-safe SEEDED values.

terraform {
  required_version = ">= 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = var.aws_region
  access_key                  = var.aws_access_key
  secret_key                  = var.aws_secret_key
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true

  endpoints {
    s3     = var.localstack_endpoint
    iam    = var.localstack_endpoint
    lambda = var.localstack_endpoint
    sts    = var.localstack_endpoint
  }
}

# ────────────────────────────────────────────────────────────────────────────
# S3 — deliberately misconfigured
# Findings expected:
#   tfsec:   aws-s3-no-public-access-cidr (HIGH), aws-s3-no-versioning (HIGH)
#   Checkov: CKV_AWS_20 (public ACL), CKV_AWS_21 (versioning),
#            CKV_AWS_18 (access logging), CKV_AWS_19 (SSE encryption)
#            CKV2_AWS_6 (public access block missing)
# Cross-links: FB-W05-12 (S3 enum from leaked key), FB-W06-16 (Prowler finding)
# ────────────────────────────────────────────────────────────────────────────

resource "aws_s3_bucket" "fambam_static" {
  bucket = "fambam-static"
  # No versioning, no SSE, no logging, no public access block — intentional
}

resource "aws_s3_bucket_acl" "fambam_static_public" {
  bucket = aws_s3_bucket.fambam_static.id
  acl    = "public-read" # MISCONFIGURATION: public read ACL
}

resource "aws_s3_bucket" "fambam_assets" {
  bucket = "fambam-assets"
}

resource "aws_s3_bucket_acl" "fambam_assets_public" {
  bucket = aws_s3_bucket.fambam_assets.id
  acl    = "public-read" # MISCONFIGURATION: public read ACL
}

# ────────────────────────────────────────────────────────────────────────────
# IAM — deliberately misconfigured
# Findings expected:
#   tfsec:   aws-iam-no-policy-wildcards (CRITICAL)
#   Checkov: CKV_AWS_40 (IAM policy with wildcard Resource),
#            CKV_AWS_274 (AdministratorAccess policy attached)
# Cross-links: FB-W05-13 (IAM enum via Pacu), FB-W06-15 (PassRole exploit),
#              FB-W06-16 (Prowler IAM checks)
# ────────────────────────────────────────────────────────────────────────────

resource "aws_iam_policy" "fambam_deploy_policy" {
  name        = "fambam-deploy-policy"
  description = "Training: deploy user policy — intentionally overly permissive"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "iam:PassRole",
          "lambda:UpdateFunctionCode",
          "lambda:InvokeFunction",
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket"
        ]
        Resource = "*" # MISCONFIGURATION: should scope to specific ARNs
      }
    ]
  })
}

resource "aws_iam_user" "fambam_deploy" {
  name = "fambam-deploy"
}

resource "aws_iam_user_policy_attachment" "fambam_deploy_attach" {
  user       = aws_iam_user.fambam_deploy.name
  policy_arn = aws_iam_policy.fambam_deploy_policy.arn
}

resource "aws_iam_role" "fambam_admin_role" {
  name = "fambam-admin-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

# MISCONFIGURATION: AdministratorAccess attached to Lambda role
resource "aws_iam_role_policy_attachment" "fambam_admin_role_admin" {
  role       = aws_iam_role.fambam_admin_role.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# ────────────────────────────────────────────────────────────────────────────
# Lambda — deliberately misconfigured
# Findings expected:
#   tfsec:   aws-lambda-enable-tracing (LOW)
#   Checkov: CKV_AWS_45 (plaintext env var), CKV_AWS_50 (no X-Ray tracing),
#            CKV_AWS_116 (no DLQ), CKV_AWS_117 (not inside VPC)
# Cross-links: FB-W06-15 (PassRole exploit on this function),
#              FB-W06-16 (Prowler Lambda check)
# ────────────────────────────────────────────────────────────────────────────

resource "aws_lambda_function" "fambam_cron_cleanup" {
  function_name = "fambam-cron-cleanup"
  role          = aws_iam_role.fambam_admin_role.arn
  handler       = "index.handler"
  runtime       = "python3.11"

  # Source: S3 object in training bucket (requires docker compose up for apply)
  s3_bucket = aws_s3_bucket.fambam_static.id
  s3_key    = "lambda/fambam-cron-cleanup.zip"

  environment {
    variables = {
      # MISCONFIGURATION: plaintext credential in environment variable
      # Should use SSM Parameter Store or Secrets Manager
      DB_CONNECTION_STRING = "mongodb://fambam-dev-user:SEEDED_TRAINING_ONLY@localhost:27017/Fambam-DEV"
      ENV                  = "production"
    }
  }

  # No kms_key_arn → MISCONFIGURATION: environment variables not encrypted at rest
  # No tracing_config → MISCONFIGURATION: X-Ray tracing disabled
  # No dead_letter_config → MISCONFIGURATION: no DLQ for failed invocations
  # Not inside VPC → MISCONFIGURATION: Lambda accessible from public internet
}
