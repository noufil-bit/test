module "vpc" {
  source = "./vpc"
}

module "security_group" {
  source = "./sg"
  vpc_id = module.vpc.vpc_id
}

module "key_pair" {
  source = "./key"
}