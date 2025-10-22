output "control_plane_vpc_id" {
  description = "Control Plane VPC ID"
  value       = module.cp_vpc.vpc_id
}

output "data_plane_vpc_id" {
  description = "Data Plane VPC ID"
  value       = module.dp_vpc.vpc_id
}

output "vpc_peering_connection_id" {
  description = "VPC Peering Connection ID"
  value       = module.vpc_peering.peering_id
}
