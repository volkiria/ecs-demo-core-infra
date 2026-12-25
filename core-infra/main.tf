module "vpc" {
  source   = "git::https://x-token-auth:$GH_PAT@github.com/volkiria/tf-aws-vpc.git"
  for_each = var.vpcs

  region                   = var.region
  vpc_name                 = "${each.value.vpc_base_name}-${var.environment}"
  vpc_cidr                 = each.value.vpc_cidr
  public_subnets           = each.value.public_subnets
  private_subnets          = each.value.private_subnets
  tgw_subnets              = each.value.tgw_subnets
  tgw_map                  = each.value.tgw_map
  tags                     = merge(var.tags, each.value.tags)
  disable_internet_gateway = each.value.disable_internet_gateway
  enable_regional_nat      = each.value.enable_regional_nat
}


