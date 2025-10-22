
# VPC Peering Connection

resource "aws_vpc_peering_connection" "this" {
  vpc_id      = var.vpc_id_requester
  peer_vpc_id = var.vpc_id_accepter
  auto_accept = true

  tags = {
    Name        = var.peering_name
    Environment = "dev"
  }
}


# Control Plane → Data Plane Routes

# Public subnet route
resource "aws_route" "cp_public_to_dp" {
  route_table_id            = var.cp_public_rt_id
  destination_cidr_block    = var.dp_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id

  depends_on = [aws_vpc_peering_connection.this]
}

# Private subnet route
resource "aws_route" "cp_private_to_dp" {
  route_table_id            = var.cp_private_rt_id
  destination_cidr_block    = var.dp_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id

  depends_on = [aws_vpc_peering_connection.this]
}


# Data Plane → Control Plane Routes

# Public subnet route
resource "aws_route" "dp_public_to_cp" {
  route_table_id            = var.dp_public_rt_id
  destination_cidr_block    = var.cp_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id

  depends_on = [aws_vpc_peering_connection.this]
}

# Private subnet route
resource "aws_route" "dp_private_to_cp" {
  route_table_id            = var.dp_private_rt_id
  destination_cidr_block    = var.cp_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id

  depends_on = [aws_vpc_peering_connection.this]
}


# Outputs
output "peering_connection_id" {
  value = aws_vpc_peering_connection.this.id
}
