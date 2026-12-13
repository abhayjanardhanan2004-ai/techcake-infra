variable "name" {
  description = "Name prefix for security groups"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security groups are created"
  type        = string
}

variable "alb_ingress_cidrs" {
  description = "CIDR ranges allowed to access the ALB"
  type        = list(string)
}

variable "alb_http_port" {
  description = "ALB HTTP listener port"
  type        = number
  default     = 80
}

variable "alb_https_port" {
  description = "ALB HTTPS listener port"
  type        = number
  default     = 443
}

variable "app_port" {
  description = "Application port"
  type        = number
  default     = 8000
}

variable "database_port" {
  description = "Database port"
  type        = number
  default     = 3306
}

variable "tags" {
  description = "Tags applied to security groups"
  type        = map(string)
  default     = {}
}

variable "cache_port" {
  description = "ElastiCache Valkey or Redis port"
  type        = number
  default     = 6379
}
