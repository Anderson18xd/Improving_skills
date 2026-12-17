# trivy:ignore:AVD-AWS-0053
resource "aws_lb" "alb" {
  name                       = "alb-${var.project}-${var.environment}"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.alb_sg.id]
  subnets                    = var.subnet_ids
  drop_invalid_header_fields = true
  enable_deletion_protection = false

  tags = {
    Name        = "alb-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

# trivy:ignore:AVD-AWS-0054
resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_group.arn
  }
}

resource "aws_lb_target_group" "target_group" {
  name        = "lb-tg-${var.project}-${var.environment}"
  port        = 80
  protocol    = "HTTP"
  target_type = var.is_ecr ? "ip" : "instance"
  health_check {
    enabled = true
    path    = "/"
  }
  vpc_id = var.vpc_id
}

resource "aws_lb_target_group_attachment" "test" {
  count            = var.is_ecr ? 0 : 1
  target_group_arn = aws_lb_target_group.target_group.arn
  target_id        = var.ec2_instances
  port             = 80
}

resource "aws_security_group" "alb_sg" {
  name        = "allow-http-${var.project}-${var.environment}"
  description = "Allow http traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "security-group-alb-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

# trivy:ignore:AVD-AWS-0107
resource "aws_vpc_security_group_ingress_rule" "ingress_sg_alb" {
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# trivy:ignore:AVD-AWS-0104
resource "aws_vpc_security_group_egress_rule" "egress_sg_alb" {
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

