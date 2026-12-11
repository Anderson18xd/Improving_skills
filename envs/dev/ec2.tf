module "ec2" {
  source           = "../../modules/ec2"
  environment      = var.environment
  project          = var.project
  vpc_id           = module.vpc.vpc_id
  subnet_id        = module.vpc.public-subnet_id["subnet-1"]
  instance_profile = module.iam.name_instance_profile
  with_cloudfront = false 
}