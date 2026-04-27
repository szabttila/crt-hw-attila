variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the application EC2 instances"
  type        = string
  default     = "ami-0c101f26f147fa7fd" # Amazon Linux 2023, us-east-1
}
