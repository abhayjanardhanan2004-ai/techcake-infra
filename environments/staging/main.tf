terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "techcake-terraform-state-035242334216-ap-south-1"
    key          = "environments/staging/terraform.tfstate"
    encrypt      = true
    region       = "ap-south-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project = "techcake"
    }
  }
}
