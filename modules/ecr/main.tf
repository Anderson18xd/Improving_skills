resource "aws_ecr_repository" "ecr" {
  name                 = "ecr-${var.project}-${var.environment}"
  image_tag_mutability = "IMMUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
  tags = {
    Name        = "ecr-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}
