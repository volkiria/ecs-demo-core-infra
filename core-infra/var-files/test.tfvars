region           = "eu-west-1"
environment      = "test"
environment_type = "nonprod"
application      = "core-infra"
tags = {
  "Application"     = "core-infra",
  "Purpose"         = "demo"
  "EnvironmentType" = "nonprod"
}

# VPC
enable_vpces    = true
enable_site_tgw = true
vpcs = {
  core = {
    vpc_base_name            = "core"
    vpc_cidr                 = "10.100.0.0/16"
    disable_internet_gateway = false
    enable_regional_nat      = false
    tgw_subnets = {
      "tgw-a-1" = {
        az                 = "a"
        subnet_name_suffix = "tgw"
        subnet_cidr        = "10.100.1.0/28"
        tags               = { Dedicated = "tgw" }
      }
      "tgw-b-1" = {
        az                 = "b"
        subnet_name_suffix = "tgw"
        subnet_cidr        = "10.100.1.16/28"
        default_gateway    = "nat"
        tags               = { Dedicated = "tgw" }
      }
    }
    private_subnets = {
      "app-a-1" = {
        az                 = "a"
        subnet_name_suffix = "app"
        subnet_cidr        = "10.100.2.0/24"
        default_gateway    = "tgw"
        tags               = { Dedicated = "app" }
      }
      "app-b-1" = {
        az                 = "b"
        subnet_name_suffix = "app"
        subnet_cidr        = "10.100.3.0/24"
        default_gateway    = "tgw"
        tags               = { Dedicated = "app" }
      }
      "data-a-1" = {
        az                 = "a"
        subnet_name_suffix = "data"
        subnet_cidr        = "10.100.4.0/24"
        default_gateway    = "tgw"
        tags               = { Dedicated = "data" }
      }
      "data-b-1" = {
        az                 = "b"
        subnet_name_suffix = "data"
        subnet_cidr        = "10.100.5.0/24"
        default_gateway    = "tgw"
        tags               = { Dedicated = "data" }
      }
      "lambda-a-1" = {
        az                 = "a"
        subnet_name_suffix = "lambda"
        subnet_cidr        = "10.100.6.0/24"
        tags               = { Dedicated = "lambda" }
      }
      "lambda-b-1" = {
        az                 = "b"
        subnet_name_suffix = "lambda"
        subnet_cidr        = "10.100.7.0/24"
        tags               = { Dedicated = "lambda" }
      }
      "vpce-a-1" = {
        az                 = "a"
        subnet_name_suffix = "vpce"
        subnet_cidr        = "10.100.8.0/24"
        tags               = { Dedicated = "vpce" }
      }
      "vpce-b-1" = {
        az                 = "b"
        subnet_name_suffix = "vpce"
        subnet_cidr        = "10.100.9.0/24"
        tags               = { Dedicated = "vpce" }
      }
    }
    tags = { "Application" = "core-infra" }
  }
}

# ECS

ecs_cluster_base_name = "core-cluster"
container_insights    = "enabled"
ecs_exec = {
  enabled           = true,
  logging           = "OVERRIDE",
  enable_logging_s3 = true
  # enable_logging_cwlogs = true
}
