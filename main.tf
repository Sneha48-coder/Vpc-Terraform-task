provider "aws" {
  region = var.region
}

# Control Plane VPC
module "cp_vpc" {
  source              = "./modules/vpc"
  vpc_name            = "control-plane-vpc"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  az                  = "us-east-2a"
}

# Data Plane VPC
module "dp_vpc" {
  source              = "./modules/vpc"
  vpc_name            = "data-plane-vpc"
  vpc_cidr            = "10.1.0.0/16"
  public_subnet_cidr  = "10.1.1.0/24"
  private_subnet_cidr = "10.1.2.0/24"
  az                  = "us-east-2b"
}

# VPC Peering
module "vpc_peering" {
  source = "./modules/peering"

  vpc_id_requester = module.cp_vpc.vpc_id
  vpc_id_accepter  = module.dp_vpc.vpc_id
  peering_name     = "cp-dp-peering"

  # Pass all route tables
  cp_public_rt_id  = module.cp_vpc.public_route_table_id
  cp_private_rt_id = module.cp_vpc.private_route_table_id
  dp_public_rt_id  = module.dp_vpc.public_route_table_id
  dp_private_rt_id = module.dp_vpc.private_route_table_id

  cp_vpc_cidr = module.cp_vpc.vpc_cidr
  dp_vpc_cidr = module.dp_vpc.vpc_cidr
}


# Security Group for Control Plane
module "cp_sg" {
  source         = "./modules/security"
  sg_name        = "cp-ssh-sg"
  sg_description = "Control Plane Security Group"
  vpc_id         = module.cp_vpc.vpc_id
  allowed_ssh_ip = var.allowed_ssh_ip
  peer_vpc_cidr  = module.dp_vpc.vpc_cidr
}

# Security Group for Data Plane
module "dp_sg" {
  source          = "./modules/security"
  sg_name         = "dp-ssh-sg"
  sg_description  = "Data Plane Security Group"
  vpc_id          = module.dp_vpc.vpc_id
  allowed_ssh_ip  = var.allowed_ssh_ip
  peer_vpc_cidr  = module.cp_vpc.vpc_cidr
}
