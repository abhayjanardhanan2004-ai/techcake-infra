provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "techcake"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
