module "vpc" {
  # checkov:skip=CKV_TF_1: The versions are confirmed as an acceptable option
  source   = "git::https://github.com/volkiria/tf-aws-vpc.git?ref=v1.0"
  for_each = var.vpcs

  region                   = var.region
  vpc_name                 = "${var.environment}-${each.value.vpc_base_name}-vpc"
  vpc_cidr                 = each.value.vpc_cidr
  public_subnets           = each.value.public_subnets
  private_subnets          = each.value.private_subnets
  tgw_subnets              = each.value.tgw_subnets
  tgw_map                  = each.value.tgw_map
  tags                     = merge(var.tags, each.value.tags)
  disable_internet_gateway = each.value.disable_internet_gateway
  enable_regional_nat      = each.value.enable_regional_nat
}


