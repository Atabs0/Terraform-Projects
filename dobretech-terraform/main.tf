# PRIMARY VPC
module "primary_vpc" {
  source = "./modules/vpc"

  name                 = "primary"
  vpc_cidr             = var.primary_vpc_cidr
  region               = var.aws_region
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
  azs                  = ["us-east-1a", "us-east-1b"]
}

# DR VPC
module "dr_vpc" {
  source = "./modules/vpc"

  name                 = "dr"
  vpc_cidr             = var.dr_vpc_cidr
  region               = var.aws_region
  public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
  private_subnet_cidrs = ["10.1.10.0/24", "10.1.20.0/24"]
  azs                  = ["us-east-1a", "us-east-1b"]
}

# VPC PEERING
module "peering" {
  source = "./modules/peering"

  primary_vpc_id                  = module.primary_vpc.vpc_id
  dr_vpc_id                      = module.dr_vpc.vpc_id
  primary_vpc_cidr               = module.primary_vpc.vpc_cidr
  dr_vpc_cidr                   = module.dr_vpc.vpc_cidr
  primary_public_route_table_ids  = [module.primary_vpc.public_route_table_id]
  primary_private_route_table_ids = [module.primary_vpc.private_route_table_id]
  dr_public_route_table_ids       = [module.dr_vpc.public_route_table_id]
  dr_private_route_table_ids      = [module.dr_vpc.private_route_table_id]
}

# PRIMARY SECURITY
module "primary_security" {
  source = "./modules/security"

  vpc_id             = module.primary_vpc.vpc_id
  primary_vpc_cidr   = module.primary_vpc.vpc_cidr
  dr_vpc_cidr        = module.dr_vpc.vpc_cidr
  public_subnet_ids  = module.primary_vpc.public_subnet_ids
  private_subnet_ids = module.primary_vpc.private_subnet_ids
  vpc_name           = "primary"
}

# DR SECURITY
module "dr_security" {
  source = "./modules/security"

  vpc_id             = module.dr_vpc.vpc_id
  primary_vpc_cidr   = module.primary_vpc.vpc_cidr
  dr_vpc_cidr        = module.dr_vpc.vpc_cidr
  public_subnet_ids  = module.dr_vpc.public_subnet_ids
  private_subnet_ids = module.dr_vpc.private_subnet_ids
  vpc_name           = "dr"
}

# S3 BUCKET
module "s3" {
  source = "./modules/s3"

  bucket_name   = var.bucket_name
  project_name  = var.project_name
}

# SNS TOPIC
module "sns" {
  source = "./modules/sns"

  topic_name    = var.sns_topic_name
  admin_email   = var.admin_email
  user_email    = var.user_email
  project_name  = var.project_name
}

# IAM ROLE & INSTANCE PROFILE
module "iam" {
  source = "./modules/iam"

  project_name    = var.project_name
  s3_bucket_arn   = module.s3.bucket_arn
  sns_topic_arn   = module.sns.topic_arn
}

# PRIMARY ALB
module "primary_alb" {
  source = "./modules/alb"

  name              = "primary"
  vpc_id            = module.primary_vpc.vpc_id
  public_subnet_ids = module.primary_vpc.public_subnet_ids
  alb_sg_id         = module.primary_security.alb_sg_id
  vpc_name          = "primary"
  project_name      = var.project_name
}

# DR ALB
module "dr_alb" {
  source = "./modules/alb"

  name              = "dr"
  vpc_id            = module.dr_vpc.vpc_id
  public_subnet_ids = module.dr_vpc.public_subnet_ids
  alb_sg_id         = module.dr_security.alb_sg_id
  vpc_name          = "dr"
  project_name      = var.project_name
}

# PRIMARY COMPUTE (ASG)
module "primary_compute" {
  source = "./modules/compute"

  name                  = "primary"
  vpc_name              = "primary"
# private_subnet_ids    = module.primary_vpc.private_subnet_ids
  private_subnet_ids    = module.primary_vpc.public_subnet_ids
  ec2_sg_id             = module.primary_security.ec2_sg_id
  instance_profile_name = module.iam.instance_profile_name
  target_group_arn      = module.primary_alb.target_group_arn
  ami_id                = var.ami_id
  project_name          = var.project_name
  bucket_name           = var.bucket_name
  sns_topic_arn         = module.sns.topic_arn
  min_size              = 2
  max_size              = 4
  desired_capacity      = 2
  generate_key_pair = true
}

# DR COMPUTE (ASG)
module "dr_compute" {
  source = "./modules/compute"

  name                  = "dr"
  vpc_name              = "dr"
# private_subnet_ids    = module.dr_vpc.private_subnet_ids
  private_subnet_ids    = module.dr_vpc.public_subnet_ids
  ec2_sg_id             = module.dr_security.ec2_sg_id
  instance_profile_name = module.iam.instance_profile_name
  target_group_arn      = module.dr_alb.target_group_arn
  ami_id                = var.ami_id
  project_name          = var.project_name
  bucket_name           = var.bucket_name
  sns_topic_arn         = module.sns.topic_arn
  min_size              = 2
  max_size              = 4
  desired_capacity      = 2
  generate_key_pair = true
}

# ROUTE53 DNS FAILOVER
module "route53" {
  source = "./modules/route53"

  domain_name           = var.domain_name
  primary_alb_dns_name  = module.primary_alb.alb_dns_name
  primary_alb_zone_id   = module.primary_alb.alb_zone_id
  dr_alb_dns_name       = module.dr_alb.alb_dns_name
  dr_alb_zone_id        = module.dr_alb.alb_zone_id
  project_name          = var.project_name
}

# MONITORING & CLOUDWATCH ALARMS
module "monitoring" {
  source = "./modules/monitoring"

  project_name                    = var.project_name
  primary_asg_name               = module.primary_compute.autoscaling_group_name
  dr_asg_name                    = module.dr_compute.autoscaling_group_name
  primary_alb_arn_suffix         = module.primary_alb.alb_arn_suffix
  dr_alb_arn_suffix             = module.dr_alb.alb_arn_suffix
  primary_target_group_arn_suffix = module.primary_alb.target_group_arn_suffix
  dr_target_group_arn_suffix     = module.dr_alb.target_group_arn_suffix
  sns_topic_arn                  = module.sns.topic_arn
  environment                    = "production"
}