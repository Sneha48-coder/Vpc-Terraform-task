variable "vpc_id_requester" {
  description = "VPC ID of the requester (Control Plane)"
}

variable "vpc_id_accepter" {
  description = "VPC ID of the accepter (Data Plane)"
}

variable "peering_name" {
  description = "Name for the VPC peering connection"
}

# Route table IDs
variable "cp_public_rt_id" {
  description = "Control Plane Public Route Table ID"
}
variable "cp_private_rt_id" {
  description = "Control Plane Private Route Table ID"
}
variable "dp_public_rt_id" {
  description = "Data Plane Public Route Table ID"
}
variable "dp_private_rt_id" {
  description = "Data Plane Private Route Table ID"
}

# CIDRs
variable "cp_vpc_cidr" {
  description = "CIDR block of the Control Plane VPC"
}
variable "dp_vpc_cidr" {
  description = "CIDR block of the Data Plane VPC"
}
