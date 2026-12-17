data "aws_iam_policy_document" "trust" {
  version = "2012-10-17"

  statement {

    sid = "ALlowLambdaAssumeRol"

    actions = [
      "sts:AssumeRole",
    ]
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "rol_ec2" {
  name               = "role-lambda-processor"
  assume_role_policy = data.aws_iam_policy_document.trust.json

  tags = {
    Environment = "dev"
  }
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.rol_ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

data "aws_iam_policy_document" "policy" {
  version = "2012-10-17"

  statement {

    sid = "ReadSSM"

    actions = [
      "ssm:GetParameter",
    ]
    effect    = "Allow"
    resources = ["arn:aws:ssm:us-east-1:123456789012:parameter/app/prod/*"]
  }
  statement {

    sid = "ALlowS3Actions"

    actions = [
      "s3:PutObject",
      "s3:GetObject"
    ]
    effect    = "Allow"
    resources = ["arn:aws:s3:::mi-bucket-reportes/*"]
  }
}

resource "aws_iam_role_policy" "policy" {
  role   = aws_iam_role.rol_ec2.name
  policy = data.aws_iam_policy_document.policy.json
}