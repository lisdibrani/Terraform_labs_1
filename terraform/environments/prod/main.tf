# Production environment configuration

module "prod_infrastructure" {
  source = "../../"

  aws_region      = var.aws_region
  environment     = "prod"
  vpc_cidr_block  = "10.1.0.0/16"
  instance_type   = "t2.small"
  instance_count  = 2
}
