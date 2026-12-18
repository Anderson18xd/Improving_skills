data "aws_iam_openid_connect_provider" "oidc" {
  url = "https://token.actions.githubusercontent.com"
}

data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "trust" {
  statement {
    sid    = "OnlyRepo"
    effect = "Allow"
    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]
    principals {
      type = "Federated"
      identifiers = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/token.actions.githubusercontent.com"
      ]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:Anderson18xd/Improving_skills:ref:refs/heads/main"]
    }
  }
}

resource "aws_iam_role" "rol" {
  name               = "rol_oicd"
  assume_role_policy = data.aws_iam_policy_document.trust.json

  tags = {
    Name        = "cluster-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_iam_role_policy_attachment" "attach_readonly" {
  role       = aws_iam_role.rol.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

