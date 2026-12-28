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
    tags = optional(map(string), {})
  }))
}

variable "enable_vpces" {
  description = "The flag to disable the creation of VPCEs while having them configured (intended for the DR site)"
  type        = bool
  default     = false
}

variable "tgw_id" {
  description = "The ID of the existing TGW to be used as the default TGW for the site. If enable_site_tgw is set to true, thsi will take preference and tgw_id defined with this variable will be ignored."
  type        = string
  default     = null
}


variable "enable_site_tgw" {
  description = "The flag to enables the creation of TGW for the site/environment and creation of attachments"
  type        = bool
  default     = false
}
