# Techcake Infrastructure — Terraform Foundations

## Overview
Terraform foundation project for AWS infrastructure.

- Terraform: 1.17.x
- AWS provider: 6.x
- AWS region: ap-south-1 (Mumbai)
- Default project tag: Project = techcake
- Remote state: Amazon S3
- Locking: Native S3 lock file (`use_lockfile = true`)
- DynamoDB locking: Not used

## Repository Structure

- `bootstrap/main.tf` — creates and configures the remote state bucket.
- `environments/dev/main.tf` — configures the development environment and monthly budget.
- `.gitignore` — excludes Terraform state, local files, and sensitive variable files.

## S3 Remote State

Bucket: `techcake-terraform-state-451782721864-ap-south-1`

The bucket was created first using temporary local state. This solves the chicken-and-egg problem: the S3 backend bucket must exist before Terraform can use it.

The bootstrap state was then migrated using:

`terraform init -migrate-state`

Security settings:
- Versioning enabled.
- AES256 server-side encryption.
- All four S3 Block Public Access settings enabled.

State keys:
- Bootstrap: `bootstrap/terraform.tfstate`
- Development: `dev/terraform.tfstate`

## State Locking

The development backend uses `use_lockfile = true`.

Lock object: `dev/terraform.tfstate.tflock`

Two concurrent Terraform plan operations were tested against the same state. The second operation returned:

`Error acquiring the state lock`

AWS S3 returned HTTP 412 `PreconditionFailed`. After the lock was released, a subsequent plan completed successfully with no changes.

This demonstrates protection against concurrent operations on the same Terraform state. No DynamoDB table is required.

## Development Budget

Terraform manages the following AWS cost budget:

| Setting | Value |
|---|---|
| Name | techcake-monthly-budget |
| Type | COST |
| Monthly limit | 40 USD |
| Budgets API region | us-east-1 |
| Notification thresholds | 50%, 80%, 100% |
| Notification type | ACTUAL |
| Comparison | GREATER_THAN |

Notifications are configured for the supplied email address. The budget and thresholds were verified using AWS CLI.

## Useful Commands

Run these commands from the relevant Terraform directory:

- `terraform init`
- `terraform fmt -check -recursive`
- `terraform validate`
- `terraform plan -var="alert_email=YOUR_EMAIL_ADDRESS"`
- `terraform apply -var="alert_email=YOUR_EMAIL_ADDRESS"`

Replace the placeholder with your notification email address.

## State Security

Terraform state may contain resource identifiers, infrastructure details, configuration values, and sensitive information.

- Keep state in a private S3 bucket.
- Enable encryption and versioning.
- Block public access.
- Use native S3 state locking.
- Never commit state files, credentials, passwords, or sensitive `.tfvars` files.
- Restrict state bucket access with least-privilege IAM policies.

## AWS Identity Security Note

The initial lab verification used the AWS account root identity. For routine development and production, use a dedicated IAM role or user with only the permissions required. Do not use root credentials for routine automation.

## Verification Summary

- S3 remote state created and configured.
- Bootstrap state migrated to S3.
- S3 versioning, encryption, and public access blocking verified.
- Terraform and AWS provider versions constrained.
- Default project tag configured.
- USD 40 monthly budget created by Terraform.
- 50%, 80%, and 100% actual cost notifications configured.
- Native S3 state locking demonstrated.
- Development Terraform plan completed with no changes.
