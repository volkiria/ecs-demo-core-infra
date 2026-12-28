variable "ecs_cluster_base_name" {
  type        = string
  description = "The name of the ECS cluster"
}

variable "container_insights" {
  type        = string
  description = "ECS cluster Container Instance feature configuration"
  default     = "disabled"
}

variable "allowed_capacity_providers" {
  type    = list(string)
  default = ["FARGATE_SPOT"]
}

variable "default_capacity_provider" {
  type    = string
  default = "FARGATE_SPOT"
}

variable "ecs_exec" {
  type = object({
    enabled               = optional(bool, false)
    logging               = optional(string, "DEFAULT")
    kms_key_id            = optional(string, null)
    enable_logging_s3     = optional(bool, false),
    enable_logging_cwlogs = optional(bool, false),
  })
  default = {
    enabled               = false,
    logging               = "DEFAULT",
    kms_key_id            = null,
    enable_logging_s3     = false,
    enable_logging_cwlogs = false,
  }
}
