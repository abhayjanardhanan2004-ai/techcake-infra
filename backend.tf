terraform {
  backend "s3" {
    bucket       = "techcake-terraform-state-035242334216-us-east-1"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
