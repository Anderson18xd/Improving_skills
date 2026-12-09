module "ec2" {
  source          = "../../modules/ec2"
  project         = var.project
  environment     = var.environment
  vpc_id          = module.vpc.private_subnets
  subnet_id       = module.vpc.private_subnets
  with_cloudfront = true
}
