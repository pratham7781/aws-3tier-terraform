locals {
  name = "${var.project_name}-${var.environment}"
  # Use the first 2 Availability Zones in the region
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}

data "aws_availability_zones" "available" {
  state = "available"
}

# 1. Network: VPC, subnets in 2 AZs, IGW, NAT, route tables
module "vpc" {
  source   = "../../modules/vpc"
  name     = local.name
  vpc_cidr = var.vpc_cidr
  azs      = local.azs
}

# 2. Security groups chained ALB -> App -> DB
module "security" {
  source = "../../modules/security"
  name   = local.name
  vpc_id = module.vpc.vpc_id
}

# 3. Web tier: public Application Load Balancer
module "alb" {
  source            = "../../modules/alb"
  name              = local.name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
}

# 4. App tier: EC2 Auto Scaling Group in private subnets
module "asg" {
  source                 = "../../modules/asg"
  name                   = local.name
  instance_type          = var.instance_type
  private_app_subnet_ids = module.vpc.private_app_subnet_ids
  app_sg_id              = module.security.app_sg_id
  target_group_arn       = module.alb.target_group_arn
}

# 5. Data tier: RDS MySQL in isolated DB subnets
module "rds" {
  source         = "../../modules/rds"
  name           = local.name
  db_subnet_ids  = module.vpc.private_db_subnet_ids
  db_sg_id       = module.security.db_sg_id
  instance_class = var.db_instance_class
  multi_az       = var.db_multi_az
}

# 6. Monitoring: CloudWatch alarms -> SNS -> email
module "monitoring" {
  source                  = "../../modules/monitoring"
  name                    = local.name
  alert_email             = var.alert_email
  asg_name                = module.asg.asg_name
  alb_arn_suffix          = module.alb.alb_arn_suffix
  target_group_arn_suffix = module.alb.target_group_arn_suffix
  db_instance_id          = module.rds.db_instance_id
}
