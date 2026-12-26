variable "region" {
  description = "The AWS region"
  type        = string
  nullable    = true
  default     = null
}

variable "application" {
  description = "The application (or infrastructure category) that infrastructure belongs to"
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

variable "tags" {
  description = "The map of tags to be assigned to resources"
  type        = map(string)
  default     = {}
}
