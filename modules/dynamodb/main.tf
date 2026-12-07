resource "aws_autoscaling_group" "asg" {
  name_prefix = "asg-${var.project}-${var.environment}"
  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }
  vpc_zone_identifier = var.private_subnets
  target_group_arns   = var.target_group_arns
  min_size            = 2
  desired_capacity    = 2
  max_size            = 4
  health_check_type   = "ELB"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

resource "aws_launch_template" "lt" {
  name_prefix            = "lt-${var.project}-${var.environment}-"
  image_id               = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  iam_instance_profile {
    name = var.iam_instance_profile
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl start nginx
    systemctl enable nginx
    echo "<h1>Hola desde NGINX en Terraform</h1>" > /var/www/html/index.html
  EOF
  )
}




resource "aws_security_group" "ec2_sg" {
  name        = "allow-security-alb-${var.project}-${var.environment}"
  description = "Allow security alb traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "security-group-ec2-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "ingress_sg_ec2" {
  security_group_id            = aws_security_group.ec2_sg.id
  referenced_security_group_id = var.sg_alb
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_egress_rule" "egress_sg_asg" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

