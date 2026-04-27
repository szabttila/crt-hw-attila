output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs keyed by AZ (for load balancers / reverse proxies)"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs keyed by AZ (for application servers)"
  value       = module.vpc.private_subnet_ids
}

output "s3_endpoint_id" {
  description = "S3 Gateway VPC Endpoint ID"
  value       = module.vpc.s3_endpoint_id
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.this.dns_name
}

output "app_bucket_name" {
  description = "Name of the S3 bucket used by application servers"
  value       = aws_s3_bucket.app.bucket
}
