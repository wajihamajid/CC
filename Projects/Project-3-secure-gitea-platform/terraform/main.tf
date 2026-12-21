resource "random_id" "bucket_suffix" {
  byte_length = 4
}

locals {
  bucket_name = "${var.project_name}-${var.environment}-backups-${random_id.bucket_suffix.hex}"
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner_tag
    ManagedBy   = "Terraform"
  }
}

module "network" {
  source       = "./modules/network"
  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = "10.30.0.0/16"
  subnet_cidr  = "10.30.1.0/24"
  admin_cidr   = var.admin_cidr
  common_tags  = local.common_tags
}

module "backup_bucket" {
  source      = "./modules/backup_bucket"
  bucket_name = local.bucket_name
  common_tags = local.common_tags
}

module "compute" {
  source             = "./modules/compute"
  project_name       = var.project_name
  environment        = var.environment
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = module.network.public_subnet_id
  security_group_ids = module.network.security_group_ids
  backup_bucket_arn  = module.backup_bucket.bucket_arn
  common_tags        = local.common_tags
}
