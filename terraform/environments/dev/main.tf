# Development environment configuration

module "dev_infrastructure" {
  source = "../../"

  aws_region      = var.aws_region
  environment     = "dev"
  vpc_cidr_block  = "10.0.0.0/16"
  instance_type   = "t2.micro"
  instance_count  = 1
}
