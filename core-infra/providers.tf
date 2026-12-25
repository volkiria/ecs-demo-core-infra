terraform {
  backend "s3" {}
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