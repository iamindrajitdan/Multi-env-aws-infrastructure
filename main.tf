# Development environment - single micro instance
module "dev" {
  source         = "./aws_infra"
  env            = "dev"
  instance_type  = "t2.micro"
  ami_id         = "ami-020cba7c55df1f615"  # Ubuntu 20.04 LTS
  instance_count = 1
}

# Staging environment - two small instances for testing
module "stg" {
  source         = "./aws_infra"
  env            = "stg"
  instance_type  = "t2.small"
  ami_id         = "ami-020cba7c55df1f615"  # Ubuntu 20.04 LTS
  instance_count = 2
}

# Production environment - three medium instances for scale
module "prod" {
  source         = "./aws_infra"
  env            = "prod"
  instance_type  = "t2.medium"
  ami_id         = "ami-020cba7c55df1f615"  # Ubuntu 20.04 LTS
  instance_count = 3
}
