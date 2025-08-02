# Dev Environment Outputs
output "dev_vpc_id" {
  description = "ID of the VPC (Dev)"
  value       = module.dev.vpc_id
}

output "dev_security_group_id" {
  description = "ID of the security group (Dev)"
  value       = module.dev.security_group_id
}

output "dev_instance_ids" {
  description = "IDs of the EC2 instances (Dev)"
  value       = module.dev.instance_ids
}

output "dev_instance_public_ips" {
  description = "Public IP addresses of the EC2 instances (Dev)"
  value       = module.dev.instance_public_ips
}

output "dev_dynamodb_table_name" {
  description = "Name of the DynamoDB table (Dev)"
  value       = module.dev.dynamodb_table_name
}

output "dev_s3_bucket_name" {
  description = "Name of the S3 bucket (Dev)"
  value       = module.dev.s3_bucket_name
}

# Staging Environment Outputs
output "stg_vpc_id" {
  description = "ID of the VPC (Staging)"
  value       = module.stg.vpc_id
}

output "stg_security_group_id" {
  description = "ID of the security group (Staging)"
  value       = module.stg.security_group_id
}

output "stg_instance_ids" {
  description = "IDs of the EC2 instances (Staging)"
  value       = module.stg.instance_ids
}

output "stg_instance_public_ips" {
  description = "Public IP addresses of the EC2 instances (Staging)"
  value       = module.stg.instance_public_ips
}

output "stg_dynamodb_table_name" {
  description = "Name of the DynamoDB table (Staging)"
  value       = module.stg.dynamodb_table_name
}

output "stg_s3_bucket_name" {
  description = "Name of the S3 bucket (Staging)"
  value       = module.stg.s3_bucket_name
}

# Production Environment Outputs
output "prod_vpc_id" {
  description = "ID of the VPC (Production)"
  value       = module.prod.vpc_id
}

output "prod_security_group_id" {
  description = "ID of the security group (Production)"
  value       = module.prod.security_group_id
}

output "prod_instance_ids" {
  description = "IDs of the EC2 instances (Production)"
  value       = module.prod.instance_ids
}

output "prod_instance_public_ips" {
  description = "Public IP addresses of the EC2 instances (Production)"
  value       = module.prod.instance_public_ips
}

output "prod_dynamodb_table_name" {
  description = "Name of the DynamoDB table (Production)"
  value       = module.prod.dynamodb_table_name
}

output "prod_s3_bucket_name" {
  description = "Name of the S3 bucket (Production)"
  value       = module.prod.s3_bucket_name
}
