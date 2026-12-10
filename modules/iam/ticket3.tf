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
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "rol_ecs" {
  name               = "role-ecs-backend"
  assume_role_policy = data.aws_iam_policy_document.trust.json

  tags = {
    Environment = "dev"
  }
}
resource "aws_iam_role_policy_attachment" "attachment_ecs" {
  role       = aws_iam_role.rol_ecs.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}
data "aws_iam_policy_document" "policy" {
  version = "2012-10-17"

  statement {

    sid = "PUblishSNS"

    actions = [
      "sns:Publish",
    ]
    effect    = "Allow"
    resources = ["arn:aws:sns:us-east-1:123456789012:alertas-prod*"]
  }
  statement {

    sid = "ALlowS3Actions"

    actions = [
      "kms:Decrypt"
    ]
    effect    = "Allow"
    resources = ["arn:aws:kms:us-east-1:123456789012:key/1234abcd-12ab-34cd-56ef-1234567890ab"]
  }
}

resource "aws_iam_role_policy" "policy" {
  name   = "policy_ecs"
  role   = aws_iam_role.rol_ecs.name
  policy = data.aws_iam_policy_document.policy.json
}
