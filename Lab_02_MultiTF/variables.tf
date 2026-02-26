variable "aws_region" {
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}
variable "availability_zone" {
  default = "us-east-1a"
}
variable "instance_type" {
  default = "t2.micro"
}
variable "ami_id" {
  default = "ami-0c1fe732b5494dc14" # Amazon Linux 2 for us-east-1
}
