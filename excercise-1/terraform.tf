terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # Fake credentials for plan-only testing —
  # real deployments would use IAM roles
  # or credentials injected from a secret store.
  access_key = "fake"
  secret_key = "fake"

  skip_credentials_validation = true
  skip_requesting_account_id  = true
}
