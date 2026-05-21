terraform {
  required_version = ">= 1.8.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "platform_logs" {
  source      = "../../modules/s3"
  project     = var.project
  environment = var.environment
  name        = "platform-logs"
  tags        = var.tags
}
