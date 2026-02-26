# VPC Peering Connection
resource "aws_vpc_peering_connection" "this" {
  vpc_id        = var.primary_vpc_id
  peer_vpc_id   = var.dr_vpc_id
  auto_accept   = true

  tags = {
    Name = "primary-dr-peering"
  }
}

# Primary VPC Routes to DR
# Public route tables
resource "aws_route" "primary_public_to_dr" {
  count = length(var.primary_public_route_table_ids)

  route_table_id            = var.primary_public_route_table_ids[count.index]
  destination_cidr_block    = var.dr_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id
}

# Private route tables
resource "aws_route" "primary_private_to_dr" {
  count = length(var.primary_private_route_table_ids)

  route_table_id            = var.primary_private_route_table_ids[count.index]
  destination_cidr_block    = var.dr_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id
}

# DR VPC Routes to Primary
# Public route tables
resource "aws_route" "dr_public_to_primary" {
  count = length(var.dr_public_route_table_ids)

  route_table_id            = var.dr_public_route_table_ids[count.index]
  destination_cidr_block    = var.primary_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id
}

# Private route tables
resource "aws_route" "dr_private_to_primary" {
  count = length(var.dr_private_route_table_ids)

  route_table_id            = var.dr_private_route_table_ids[count.index]
  destination_cidr_block    = var.primary_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.this.id
}