variable "name" {
  description = "Name prefix for ElastiCache resources"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the cache subnet group"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs for the cache cluster"
  type        = list(string)
}

variable "engine" {
  description = "Cache engine, such as redis or valkey"
  type        = string
  default     = "valkey"
}

variable "engine_version" {
  description = "Cache engine version"
  type        = string
  default     = "7.2"
}

variable "node_type" {
  description = "ElastiCache node instance type"
  type        = string
}

variable "num_cache_nodes" {
  description = "Number of cache nodes"
  type        = number
  default     = 1
}

variable "port" {
  description = "Cache engine port"
  type        = number
  default     = 6379
}

variable "tags" {
  description = "Tags applied to cache resources"
  type        = map(string)
  default     = {}
}
