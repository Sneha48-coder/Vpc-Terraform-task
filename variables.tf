variable "region" {
  description = "AWS region"
  default     = "us-east-2"
}

variable "allowed_ssh_ip" {
  description = "Your trusted IP for SSH access"
  default     = "103.196.7.208/32"
}