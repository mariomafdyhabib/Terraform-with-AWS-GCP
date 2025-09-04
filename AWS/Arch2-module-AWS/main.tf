provider "aws" {
  region = var.region
}

module "network" {
  source             = "./modules/vpc"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
}

module "ec2" {
  source        = "./modules/ec2"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.network.public_subnet_id
  vpc_id        = module.network.vpc_id
}

terraform {
  backend "s3" {
    bucket         = "my-arch2-terraform-state"
    key            = "arch2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-arch2"
    encrypt        = true
  }
}
