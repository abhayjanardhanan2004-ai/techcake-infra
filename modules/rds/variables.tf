variable "name" {
  description = "Name prefix for RDS resources"
  type        = string
}

variable "snapshot_identifier" {
  description = "Optional RDS snapshot identifier to restore"
  type        = string
  default     = null
}

variable "master_username" {
  description = "Master username for a new database"
  type        = string
  default     = "dbadmin"
}

variable "database_name" {
  description = "Initial database name for a new database"
  type        = string
  default     = "techcakedb"
}

variable "allocated_storage" {
  description = "Allocated database storage in GB for a new database"
  type        = number
  default     = 20
}

variable "storage_type" {
  description = "RDS storage type for a new database"
  type        = string
  default     = "gp3"
}

variable "subnet_ids" {
  description = "Private subnet IDs for the DB subnet group"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs attached to the database"
  type        = list(string)
}

variable "instance_class" {
  description = "RDS DB instance class"
  type        = string
}

variable "parameter_group_family" {
  description = "RDS parameter group family"
  type        = string
  default     = "mysql8.4"
}

variable "multi_az" {
  description = "Whether to enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups"
  type        = number
  default     = 1
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Whether to skip a final snapshot when destroying"
  type        = bool
  default     = true
}

variable "parameter_group_parameters" {
  description = "Custom MySQL parameter group settings"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to RDS resources"
  type        = map(string)
  default     = {}
}
