module "vpc" {
  source               = "../../modules/vpc"
  name                 = "techcake-staging"
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = false
  tags                 = var.tags
}

module "security_groups" {
  source            = "../../modules/security_groups"
  name              = "techcake-staging"
  vpc_id            = module.vpc.vpc_id
  alb_ingress_cidrs = ["0.0.0.0/0"]
  tags              = var.tags
}

module "rds" {
  source                  = "../../modules/rds"
  name                    = "techcake-staging-db"
  snapshot_identifier     = var.snapshot_identifier
  subnet_ids              = module.vpc.private_subnet_ids
  security_group_ids      = [module.security_groups.data_security_group_id]
  instance_class          = var.db_instance_class
  parameter_group_family  = "mysql8.4"
  multi_az                = true
  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true
  tags                    = var.tags
}

module "elasticache" {
  source             = "../../modules/elasticache"
  name               = "techcake-staging-cache"
  subnet_ids         = module.vpc.private_subnet_ids
  security_group_ids = [module.security_groups.cache_security_group_id]
  engine             = "valkey"
  engine_version     = "7.2"
  node_type          = var.cache_node_type
  num_cache_nodes    = 1
  port               = 6379
  tags               = var.tags
}
