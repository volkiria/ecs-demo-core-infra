module "ecs_cluster" {
  source = "git::https://github.com/volkiria/tf-aws-ecs.git"

  region                       = var.region
  cluster_name                 = "${local.ecs_cluster_name}-${var.region}"
  allowed_capacity_providers   = var.allowed_capacity_providers
  container_insights           = var.container_insights
  default_capacity_provider    = var.default_capacity_provider
  ecs_exec                     = local.ecs_exec
  ephemeral_storage_kms_key_id = "arn:aws:kms:${var.region}:${data.aws_caller_identity.current.account_id}:alias/${var.ephemeral_storage_kms_key_alias}"
  managed_storage_kms_key_id   = "arn:aws:kms:${var.region}:${data.aws_caller_identity.current.account_id}:alias/${var.managed_storage_kms_key_alias}"
  tags                         = var.tags
}

