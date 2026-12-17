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

Native S3 locking is configured and concurrent lock contention was successfully demonstrated. A second Terraform plan was rejected with HTTP 412 PreconditionFailed while the first plan held the lock. The first plan completed with no changes.

## Cost Awareness
Review AWS Billing and Cost Explorer regularly. Remove temporary resources when no longer required.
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

## Task 2 — Reusable Terraform Modules

### Overview

Task 2 extends the Terraform foundation with reusable AWS infrastructure modules and separate development and staging environments.

### Repository Structure

- `modules/vpc/` — VPC, public/private subnets, Internet Gateway, route tables, optional NAT Gateway, and S3 Gateway Endpoint.
- `modules/security_groups/` — tiered security groups for ALB, application, database, and cache.
- `modules/rds/` — RDS subnet group, parameter group, and database instance restored from a snapshot.
- `modules/elasticache/` — Valkey replication group and subnet group.
- `environments/dev/` — development environment configuration.
- `environments/staging/` — staging environment configuration.

Each module contains:
- `variables.tf` — typed and described input variables.
- `main.tf` — infrastructure resources.
- `outputs.tf` — values exported for use by other modules.

### Module Inputs and Outputs

| Module | Important inputs | Important outputs |
|---|---|---|
| VPC | CIDR, AZs, subnet CIDRs, NAT setting | VPC ID, subnet IDs, S3 endpoint ID |
| Security Groups | VPC ID, ingress CIDRs, application and database ports | ALB, App, Data and Cache SG IDs |
| RDS | Snapshot ID, subnet IDs, SG IDs, instance class, Multi-AZ | DB endpoint, address, port |
| ElastiCache | Private subnet IDs, SG IDs, engine, node type | Replication group ID, cache endpoint |

The environment configurations connect module outputs to other modules. For example, VPC private subnet IDs are passed to both RDS and ElastiCache. Security group IDs are passed to the corresponding database and cache resources.

### Development Environment

- Environment CIDR: `10.30.0.0/16`
- Availability Zones: `ap-south-1a`, `ap-south-1b`
- NAT Gateway: Disabled
- RDS: Single-AZ
- RDS snapshot: `djangov-rds-snapshot`
- Cache engine: Valkey 7.2
- Cache node type: `cache.t4g.micro`

Development plan result:

`Plan: 28 to add, 0 to change, 0 to destroy.`

The plan was generated and saved for review. Infrastructure has not yet been applied.

### Staging Environment

- Environment CIDR: `10.31.0.0/16`
- Availability Zones: `ap-south-1a`, `ap-south-1b`
- NAT Gateway: Disabled
- RDS: Multi-AZ enabled
- Cache engine: Valkey 7.2
- Cache node type: `cache.t4g.micro`

Staging uses a separate S3 state key:

`environments/staging/terraform.tfstate`

Staging plan result:

`Plan: 28 to add, 0 to change, 0 to destroy.`

Staging was validated and planned only. It was not applied.

### Environment State Isolation

Both environments use the same private S3 backend bucket but separate state keys:

- Development: `environments/dev/terraform.tfstate`
- Staging: `environments/staging/terraform.tfstate`
- Legacy budget state: `dev/terraform.tfstate`

Native S3 lock files are enabled with `use_lockfile = true`.

### Validation

The reusable modules and environment configurations were checked using:

- `terraform fmt`
- `terraform validate`
- `terraform plan`

Current December 2026 verification: Dev plan reported no changes. Staging passed `terraform validate` with `-backend=false`. No current staging plan was generated because its example snapshot ID is a placeholder.

### Cost and Deployment Safety

Terraform plans do not create the planned infrastructure. Review AWS pricing before applying either environment.

The RDS snapshot used for restoration contains a 400 GB database. Confirm storage and database costs before deployment. Staging Multi-AZ RDS can increase costs further.

Staging is intended for plan-only verification and must not be applied unless explicitly required and approved.

Actual variable files such as `dev.tfvars` and `staging.tfvars` are excluded by `.gitignore`. The safe template `staging.tfvars.example` is included in the repository.

### December 2026 Cost Review

Cost Explorer was checked for 1–7 December 2026 using the UnblendedCost metric.

Observed service costs (USD):

| AWS service | Observed cost |
|---|---:|
| Amazon ElastiCache | 0.00 |
| Amazon EC2 - Compute | 0.00 |
| Amazon Elastic Load Balancing | 0.0001538311 |
| Amazon RDS | -0.0000000322 |
| Amazon S3 | 0.0000119624 |
| AWS CloudShell | 0.0000186768 |

The overall Cost Explorer result was approximately 0 USD for the selected period. The result was marked Estimated, so it is not a final invoice. Small negative values may represent credits or billing adjustments.

These figures describe observed usage only. They are not estimates of the cost of deploying the planned development or staging environments.

### Historical Task 2 Deployment and Database Verification

The development environment was temporarily deployed to verify the restored database and was destroyed after successful testing.

Completed activities:

- Applied the Dev Terraform configuration: 28 resources created successfully.
- Restored the 400 GB encrypted MySQL snapshot into the Dev RDS instance.
- Confirmed the restored RDS instance was available, running MySQL 8.4.11, and configured as Single-AZ.
- Created a temporary EC2 test instance with Systems Manager access.
- Connected to the Dev RDS database from the test instance using the MySQL client and verified the database version and user.
- Created and queried a `terraform_task2_verification` test record successfully.
- Terminated the temporary EC2 test instance and removed its temporary IAM role and instance profile.
- Deleted the temporary Dev database password from SSM Parameter Store.
- Destroyed all 28 temporary Dev Terraform resources after verification.

Final cleanup verification:

- Terraform state contains only `aws_budgets_budget.monthly`.
- The existing S3 Terraform backend was preserved.
- The USD 40 monthly budget was preserved.
- Staging was validated and planned only. It was never applied.
- Production resources were not part of this deployment or cleanup.

The RDS snapshot `djangov-rds-snapshot` was retained. Snapshot storage may continue to incur AWS charges.

## Current Dev Environment Deployment — December 2026

The modular Dev environment was deployed in AWS account `035242334216`
in the Mumbai region (`ap-south-1`).

### Infrastructure

- VPC CIDR: `10.30.0.0/16`
- Two Availability Zones: `ap-south-1a` and `ap-south-1b`
- Two public and two private subnets
- Internet Gateway and S3 Gateway VPC Endpoint
- No NAT Gateway
- Separate ALB, App, Data and Cache security groups

### Database

- RDS identifier: `techcake-dev-db`
- Engine: MySQL 8.4.13
- Instance class: `db.t3.micro`
- Storage: 20 GB gp3
- Availability: Single-AZ
- Database: `techcakedb`
- Master password managed by AWS Secrets Manager

This deployment uses a fresh database, not the earlier 400 GB snapshot restoration.

### Cache

- Replication group: `techcake-dev-cache`
- Engine: Valkey 7.2
- Node type: `cache.t4g.micro`
- Status: Available
- One cache node in a private subnet

### Terraform State and Verification

The active modular Dev environment uses:

- S3 bucket: `techcake-terraform-state-035242334216-ap-south-1`
- State key: `environments/dev/terraform.tfstate`
- Encryption: Enabled
- Native S3 locking: Enabled with `use_lockfile = true`

The legacy budget state remains separately stored at `dev/terraform.tfstate`.
It tracks the existing `techcake-monthly-budget` and has been preserved.

Final Terraform plan result:

`No changes. Your infrastructure matches the configuration.`

RDS and ElastiCache were independently verified as available.

Evidence files are stored in:

- `environments/dev/dev-final-plan-evidence.txt`
- `environments/dev/rds-verification-evidence.txt`
- `environments/dev/elasticache-verification-evidence.txt`
- `evidence/dev-backend-config.txt`
- `evidence/terraform-lock-error.txt`

The monthly AWS budget is $40 USD. Review actual AWS billing and service
usage regularly. The deployed resources may incur charges.
