resource "aws_security_group" "alb" {
  name        = "${var.name}-alb-sg"
  description = "Allow public HTTP and HTTPS traffic"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-alb-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  for_each          = toset(var.alb_ingress_cidrs)
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = each.value
  from_port         = var.alb_http_port
  to_port           = var.alb_http_port
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  for_each          = toset(var.alb_ingress_cidrs)
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = each.value
  from_port         = var.alb_https_port
  to_port           = var.alb_https_port
  ip_protocol       = "tcp"
}

resource "aws_security_group" "app" {
  name        = "${var.name}-app-sg"
  description = "Allow application traffic only from ALB"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-app-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = var.app_port
  to_port                      = var.app_port
  ip_protocol                  = "tcp"
}

resource "aws_security_group" "data" {
  name        = "${var.name}-data-sg"
  description = "Allow database traffic only from application"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-data-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "data_from_app" {
  security_group_id            = aws_security_group.data.id
  referenced_security_group_id = aws_security_group.app.id
  from_port                    = var.database_port
  to_port                      = var.database_port
  ip_protocol                  = "tcp"
}


resource "aws_security_group" "cache" {
  name        = "${var.name}-cache-sg"
  description = "Allow cache traffic only from application"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-cache-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "cache_from_app" {
  security_group_id            = aws_security_group.cache.id
  referenced_security_group_id = aws_security_group.app.id
  from_port                    = var.cache_port
  to_port                      = var.cache_port
  ip_protocol                  = "tcp"
}
