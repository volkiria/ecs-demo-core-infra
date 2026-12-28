locals {
  vpcs_endpoints_iterator = var.enable_vpces ? var.vpcs : {}
}

data "aws_subnets" "vpce_subnets" {
  filter {
    name   = "tag:Dedicated"
    values = ["vpce"]
  }
}

resource "aws_security_group" "vpc_endpoints_default" {
  for_each = local.vpcs_endpoints_iterator
  # checkov:skip=CKV2_AWS_5: The SG is attached to ENIs of VPC endpoints if those are enabled. The SG will not be created if VPCEs are disabled
  name        = "${var.environment}-${each.value.vpc_base_name}-vpc-endpoints-default"
  description = "Allow HTTPS from within the ${each.value.vpc_base_name} VPC to use interface VPC endpoints in the same VPC"
  vpc_id      = module.vpc[each.key].vpc_id

  tags = merge(var.tags, {
    Name = "${var.environment}-${each.value.vpc_base_name}-vpc-endpoints-default"
  })
}

resource "aws_vpc_security_group_ingress_rule" "core_https_from_vpc" {
  for_each = local.vpcs_endpoints_iterator

  security_group_id = aws_security_group.vpc_endpoints_default[each.key].id
  description       = "HTTPS from core VPC CIDR"
  cidr_ipv4         = var.vpcs[each.key].vpc_cidr
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

module "endpoints" {
  source = "terraform-aws-modules/vpc/aws//modules/vpc-endpoints"
  # checkov:skip=CKV_TF_1: The versions are confirmed as an acceptable option
  version  = "v6.9.0"
  for_each = local.vpcs_endpoints_iterator

  vpc_id             = module.vpc[each.key].vpc_id
  security_group_ids = [aws_security_group.vpc_endpoints_default[each.key].id]

  endpoints = {
    s3 = {
      # gateway endpoint
      service         = "s3"
      service_type    = "Gateway"
      route_table_ids = [for subnet_id, parameters in module.vpc[each.key].private_subnets : parameters.rt]
      tags            = { Name = "s3-vpc-endpoint-gw" }
    },
    dynamodb = {
      # gateway endpoint
      service         = "dynamodb"
      service_type    = "Gateway"
      route_table_ids = [for subnet_id, parameters in module.vpc[each.key].private_subnets : parameters.rt]
      tags            = { Name = "dynamodb-vpc-endpoint-gw" }
    },
    ecr-api = {
      service             = "ecr.api"
      private_dns_enabled = true
      # security_group_ids  = ["sg-987654321"]
      subnet_ids = data.aws_subnets.vpce_subnets.ids
      tags       = { Name = "ecr-api-vpc-endpoint-in" }
    },
    ecr-dkr = {
      service             = "ecr.dkr"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "ecr-dkr-vpc-endpoint-in" }
    },
    bedrock-runtime = {
      service             = "bedrock-runtime"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "bedrock-runtime-vpc-endpoint-in" }
    },
    secrets-manager = {
      service             = "secretsmanager"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "secretsmanager-vpc-endpoint-in" }
    },
    kms = {
      service             = "kms"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "kms-vpc-endpoint-in" }
    },
    ssm = {
      service             = "ssm"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "ssm-vpc-endpoint-in" }
    },
    ssmmessages = {
      service             = "ssmmessages"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "ssm-vpc-endpoint-in" }
    },
    logs = {
      service             = "logs"
      private_dns_enabled = true
      subnet_ids          = data.aws_subnets.vpce_subnets.ids
      tags                = { Name = "logs-vpc-endpoint-in" }
    },
  }

  tags = var.tags
}