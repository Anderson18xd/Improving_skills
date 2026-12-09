resource "aws_ecr_repository" "ecr" {
  name                 = "ec2-${var.project}-${var.environment}"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
  tags = {
    Name        = "iam-role-ec2-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}
