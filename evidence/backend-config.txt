terraform {
  backend "s3" {
    bucket       = "techcake-terraform-state-035242334216-ap-south-1"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
