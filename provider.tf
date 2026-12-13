provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "techcake"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
