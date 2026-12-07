resource "random_password" "password" {
  length  = 16
  special = false
}

resource "aws_db_instance" "db" {
  allocated_storage      = 20
  db_name                = "my_test_db_${var.project}_${var.environment}"
  engine                 = "postgres"
  engine_version         = "16"
  instance_class         = "db.t3.micro"
  username               = "dbadmin"
  password               = random_password.password.result
  vpc_security_group_ids = [aws_security_group.sg_rds.id]
  db_subnet_group_name   = aws_db_subnet_group.rds_subnets.name
  skip_final_snapshot    = true
  publicly_accessible    = false
  multi_az               = var.multi_az
  identifier             = "db-rds-postgres-${var.project}-${var.environment}"
  tags = {
    Name        = "rds_${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_db_subnet_group" "rds_subnets" {
  name       = "db-subnet-group-${var.project}-${var.environment}"
  subnet_ids = var.name_subnet

  tags = {
    Name        = "db-subnet-group-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_security_group" "sg_rds" {
  name        = "security-group-rds-${var.project}-${var.environment}"
  description = "Habilitar trafico de sg-ec2"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "security-group-rds-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_sg-ec2" {
  security_group_id            = aws_security_group.sg_rds.id
  referenced_security_group_id = var.sg-ec2
  from_port                    = 5432
  ip_protocol                  = "tcp"
  to_port                      = 5432
}


