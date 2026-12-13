# Techcake Terraform Infrastructure

## Project Overview
A reusable Terraform foundation for managing AWS infrastructure.

## Environment
- AWS Region: us-east-1
- Terraform: 1.17.x
- AWS Provider: 6.x
- Backend: Amazon S3
- State locking: Native S3 lockfile

## Project Structure
- .gitignore: Excludes generated files and secrets
- versions.tf: Terraform and provider version constraints
- provider.tf: AWS provider and default tags
- backend.tf: Remote S3 backend configuration
- main.tf: AWS monthly budget resource
- .terraform.lock.hcl: Provider dependency lock file

## Remote State
- Bucket: techcake-terraform-state-035242334216-us-east-1
- State key: dev/terraform.tfstate
- Versioning: Enabled
- Encryption: AES256
- Block Public Access: Enabled
- Native S3 locking: use_lockfile = true
- DynamoDB locking: Not used

## AWS Budget
- Name: techcake-monthly-budget
- Monthly limit: $40 USD
- Actual spend alerts: 50%, 80%, 100%
- Notification email: abhayjanardhanan2004@gmail.com

The budget sends notifications; it does not automatically stop resources.

## Useful Terraform Commands
- terraform init
- terraform validate
- terraform plan
- terraform apply
- terraform state list
- terraform plan -refresh-only

## Security
- Terraform state files are excluded from Git.
- .terraform/ is excluded from Git.
- Private keys and variable files are excluded from Git.
- Provider versions are constrained.

## Verification
Terraform initialization, validation, planning, and apply completed successfully. The monthly budget is managed in remote Terraform state.

Native S3 locking is configured. A concurrent lock-conflict demonstration is not yet verified.

## Cost Awareness
Review AWS Billing and Cost Explorer regularly. Remove temporary resources when no longer required.
