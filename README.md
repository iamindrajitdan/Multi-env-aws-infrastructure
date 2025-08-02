# AWS Multi-Environment Infrastructure

This Terraform project provisions AWS infrastructure across three environments (dev, staging, production) using a modular approach.

## Architecture

The infrastructure includes:
- **EC2 instances** with SSH access via security groups
- **DynamoDB tables** for data storage (pay-per-request billing)
- **S3 buckets** for object storage
- **Default VPC** utilization for networking

## Environment Configuration

| Environment | Instance Type | Instance Count | Purpose |
|-------------|---------------|----------------|---------|
| dev         | t2.micro      | 1              | Development testing |
| stg         | t2.small      | 2              | Staging validation |
| prod        | t2.medium     | 3              | Production workload |

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0 installed
- AWS provider ~> 6.0

## Usage

```bash
# Initialize Terraform
terraform init

# Plan deployment
terraform plan

# Apply infrastructure
terraform apply

# Destroy infrastructure
terraform destroy
```

## Security Notes

- SSH access is currently open to 0.0.0.0/0 (consider restricting)
- Uses default VPC (consider custom VPC for production)
- Sensitive files are excluded via .gitignore

## Module Structure

```
aws_infra/
├── variables.tf    # Input variables
├── ec2.tf         # EC2 instances and security groups
├── dynamodb.tf    # DynamoDB table configuration
├── s3.tf          # S3 bucket setup
└── output.tf      # Resource outputs
```

## Outputs

Each environment exposes:
- VPC and security group IDs
- EC2 instance IDs and IP addresses
- DynamoDB table name and ARN
- S3 bucket name and ARN