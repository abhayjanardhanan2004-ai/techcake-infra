resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-subnet-group"
  subnet_ids = var.subnet_ids

  tags = merge(var.tags, {
    Name = "${var.name}-subnet-group"
  })
}

resource "aws_db_parameter_group" "this" {
  name   = "${var.name}-parameter-group"
  family = var.parameter_group_family

  dynamic "parameter" {
    for_each = var.parameter_group_parameters

    content {
      name         = parameter.key
      value        = parameter.value
      apply_method = "pending-reboot"
    }
  }

  tags = merge(var.tags, {
    Name = "${var.name}-parameter-group"
  })
}

resource "aws_db_instance" "this" {
  identifier     = var.name
  engine         = var.snapshot_identifier == null ? "mysql" : null
  instance_class = var.instance_class

  snapshot_identifier = var.snapshot_identifier

  username = var.snapshot_identifier == null ? var.master_username : null
  db_name  = var.snapshot_identifier == null ? var.database_name : null

  allocated_storage = var.snapshot_identifier == null ? var.allocated_storage : null
  storage_type      = var.snapshot_identifier == null ? var.storage_type : null
  storage_encrypted = true

  manage_master_user_password = var.snapshot_identifier == null ? true : null

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.security_group_ids
  parameter_group_name   = aws_db_parameter_group.this.name

  multi_az                = var.multi_az
  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
  copy_tags_to_snapshot   = true

  tags = merge(var.tags, {
    Name = var.name
  })
}
