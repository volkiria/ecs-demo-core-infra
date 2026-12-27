module "ecs_cluster" {
  # checkov:skip=CKV_TF_1: The versions are confirmed as an acceptable option
  source = "git::https://github.com/volkiria/tf-aws-ecs.git?ref=v1.0"

  region                       = var.region
  cluster_name                 = "${local.ecs_cluster_name}-${var.region}"
  allowed_capacity_providers   = var.allowed_capacity_providers
  container_insights           = var.container_insights
  default_capacity_provider    = var.default_capacity_provider
  ecs_exec                     = local.ecs_exec
  ephemeral_storage_kms_key_id = data.aws_kms_key.ephemeral_storage_kms_key.arn
  managed_storage_kms_key_id   = data.aws_kms_key.managed_storage_kms_key.arn
  tags                         = var.tags
}

