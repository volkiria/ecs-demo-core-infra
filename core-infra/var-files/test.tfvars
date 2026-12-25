region           = "eu-west-1"
environment      = "test"
environment_type = "nonprod"
application      = "core-infra"
tags = {
  "Application" = "core-infra",
  "Purpose"     = "demo"
}

vpcs = {
  core = {
    vpc_base_name            = "core"
    vpc_cidr                 = "10.100.0.0/16"
    disable_internet_gateway = false
    enable_regional_nat      = false
    private_subnets = {
      "app-a-1" = {
        az                 = "a"
        subnet_name_suffix = "app"
        subnet_cidr        = "10.100.2.0/24"
        default_gateway    = "nat"
      }
      "app-b-1" = {
        az                 = "b"
        subnet_name_suffix = "app"
        subnet_cidr        = "10.100.3.0/24"
        default_gateway    = "nat"
      }
      "data-a-1" = {
        az                 = "a"
        subnet_name_suffix = "data"
        subnet_cidr        = "10.100.4.0/24"
        default_gateway    = "nat"
      }
      "data-b-1" = {
        az                 = "b"
        subnet_name_suffix = "data"
        subnet_cidr        = "10.100.5.0/24"
        default_gateway    = "nat"
      }
      "lambda-a-1" = {
        az                 = "a"
        subnet_name_suffix = "lambda"
        subnet_cidr        = "10.100.6.0/24"
        default_gateway    = "nat"
      }
      "lambda-b-1" = {
        az                 = "b"
        subnet_name_suffix = "lambda"
        subnet_cidr        = "10.100.7.0/24"
        default_gateway    = "nat"
      }
    }
    tags = { "Application" = "core-infra" }
  }
}
