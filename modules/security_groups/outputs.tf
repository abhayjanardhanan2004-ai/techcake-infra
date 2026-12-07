output "alb_security_group_id" {
  description = "ID of the ALB security group"
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "ID of the application security group"
  value       = aws_security_group.app.id
}

output "data_security_group_id" {
  description = "ID of the database security group"
  value       = aws_security_group.data.id
}

output "cache_security_group_id" {
  description = "ID of the ElastiCache security group"
  value       = aws_security_group.cache.id
}
