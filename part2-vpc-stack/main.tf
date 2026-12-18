terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.region
}

module "vpc_stack" {
  source        = "./modules/vpc_stack"
  env_name      = "demo"
  vpc_cidr      = var.vpc_cidr
  instance_type = var.instance_type
}
