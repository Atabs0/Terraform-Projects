variable "primary_vpc_id" {
  description = "Primary VPC ID"
  type        = string
}

variable "dr_vpc_id" {
  description = "DR VPC ID"
  type        = string
}

variable "primary_vpc_cidr" {
  description = "Primary VPC CIDR block"
  type        = string
}

variable "dr_vpc_cidr" {
  description = "DR VPC CIDR block"
  type        = string
}

variable "primary_public_route_table_ids" {
  description = "Primary VPC public route table IDs"
  type        = list(string)
}

variable "primary_private_route_table_ids" {
  description = "Primary VPC private route table IDs"
  type        = list(string)
}

variable "dr_public_route_table_ids" {
  description = "DR VPC public route table IDs"
  type        = list(string)
}

variable "dr_private_route_table_ids" {
  description = "DR VPC private route table IDs"
  type        = list(string)
}