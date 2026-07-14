# infra/variables.tf
# Training variable defaults for LocalStack. Do not change the endpoint
# to a real AWS URL — this Terraform targets the lab sandbox only.

variable "aws_region" {
  description = "AWS region for LocalStack lab."
  type        = string
  default     = "ap-southeast-1"
}

variable "localstack_endpoint" {
  description = "LocalStack endpoint. Points at the fambam-cloud-aws container."
  type        = string
  default     = "http://localhost:4566"
}

variable "aws_access_key" {
  description = "Training-only access key for LocalStack. Not a real AWS credential."
  type        = string
  default     = "AKIAXHJYYX32SEEDED01"
  sensitive   = true
}

variable "aws_secret_key" {
  description = "Training-only secret key for LocalStack. Not a real AWS credential."
  type        = string
  default     = "k8zQ9VDAzoF9SEEDEDmpg2j71Z0QFHX4COJHuSEED"
  sensitive   = true
}
