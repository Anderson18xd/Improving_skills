resource "aws_iam_role" "rol_ec2" {
  name = "rol_ec2-${var.project}-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = "Ec2yS3"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    Name        = "iam-role-ec2-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_iam_role_policy" "policy_ec2" {
  name = "policy-rol-ec2-${var.project}-${var.environment}"
  role = aws_iam_role.rol_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Effect = "Allow"
        Resource = [
          var.arn_s3,
          "${var.arn_s3}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_ssm" {
  role       = aws_iam_role.rol_ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


resource "aws_iam_instance_profile" "instance_profile_ec2" {
  name = "instance_profile_ec2-${var.project}-${var.environment}"
  role = aws_iam_role.rol_ec2.name
}

