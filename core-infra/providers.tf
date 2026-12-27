terraform {
  required_version = ">= 1.17"
  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Environment     = var.environment
      InfraRepository = "ecs-demo-${var.application}"
    }
  }
}