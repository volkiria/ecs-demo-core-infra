variable "region" {
  description = "The AWS region"
  type        = string
}

variable "environment" {
  description = "The name of the environment being deployed"
  type        = string
}

variable "tags" {
  description = "The map of tags to be assigned to resources"
  type        = map(string)
  default     = {}
}
