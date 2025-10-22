variable "vpc_id" {
  description = "VPC ID where security group will be created"
  type        = string
}

variable "sg_name" {
  description = "Security group name"
  type        = string
}

variable "sg_description" {
  description = "Security group description"
  type        = string
}

variable "allowed_ssh_ip" {
  description = "Trusted IP for SSH access"
  type        = string
}

variable "peer_vpc_cidr" {
  description = "Peer VPC CIDR for inbound access"
  type        = string
}
