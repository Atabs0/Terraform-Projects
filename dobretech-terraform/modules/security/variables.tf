variable "vpc_id" {
  description = "VPC ID"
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

variable "public_subnet_ids" {
  description = "Public subnet IDs for NACL association"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for NACL association"
  type        = list(string)
}

variable "vpc_name" {
  description = "Name of the VPC (primary or dr)"
  type        = string
}