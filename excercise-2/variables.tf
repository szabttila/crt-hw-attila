variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "bucket_name" {
  description = "Name of the S3 backup bucket"
  type        = string
}

variable "org_id" {
  description = "AWS Organization ID — backup_uploader role can upload"
  type        = string
}

variable "retention_days" {
  description = "Number of days to retain backups before deletion"
  type        = number
  default     = 180

  validation {
    condition     = var.retention_days > 0
    error_message = "Retention days must be greater than 0."
  }
}

variable "account_id" {
  description = "AWS account ID that owns the backup bucket — used to grant KMS key admin to the account root"
  type        = string
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
