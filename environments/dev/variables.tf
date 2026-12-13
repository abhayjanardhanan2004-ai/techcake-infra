variable "vpc_cidr" {
  description = "CIDR block for the development VPC"
  type        = string
}

variable "availability_zones" {
  description = "Availability Zones for development"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
}

variable "snapshot_identifier" {
  description = "Existing RDS snapshot to restore"
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "cache_node_type" {
  description = "ElastiCache node type"
  type        = string
}

variable "tags" {
  description = "Tags for development resources"
  type        = map(string)
  default     = {}
}
