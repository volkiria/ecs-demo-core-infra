variable "region" {
  description = "The AWS region"
  type        = string
}

variable "environment" {
  description = "The environment that infrastructure belongs to"
  type        = string
}

variable "environment_type" {
  description = "The environment type that infrastructure belongs to"
  type        = string
}

variable "application" {
  description = "The application (or infrastructure category) that infrastructure belongs to"
  type        = string
}

variable "tags" {
  description = "The map of tags to be assigned to resources"
  type        = map(string)
  default     = {}
}

variable "vpcs" {
  description = "The map of VPCs with parameters"
  default     = {}
  type = map(object({
    vpc_base_name            = string
    vpc_cidr                 = string
    disable_internet_gateway = optional(bool, false)
    enable_regional_nat      = optional(bool, false)
    public_subnets = optional(map(object({
      subnet_name_suffix = string
      subnet_cidr        = string
      az                 = string
      create_nat         = optional(bool, false)
      auto_assign_pub_ip = optional(bool, false)
      tags               = optional(map(string), {})
    })), {})
    private_subnets = optional(map(object({
      subnet_name_suffix = string
      subnet_cidr        = string
      az                 = string
      default_gateway    = optional(string, null)
      nat_az             = optional(string, null)
      tgw_map_key        = optional(string, null)
      tags               = optional(map(string), {})
    })), {})
    tgw_subnets = optional(map(object({
      subnet_name_suffix = string
      subnet_cidr        = string
      az                 = string
      tags               = optional(map(string), {})
    })), {})
    tgw_map = optional(map(object({
      tgw_id  = string
      default = optional(bool, false)
    })), {})

    tags = optional(map(string), {})
  }))
}

variable "disable_vpces" {
  description = "The flag to disable the creation of VPCEs while having them configured (intended for the DR site)"
  type        = bool
  default     = false
}