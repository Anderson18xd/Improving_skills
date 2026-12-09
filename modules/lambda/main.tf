data "aws_iam_policy_document" "policy_rol_lambda" {
  version = "2012-10-17"

  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "rol_lambda" {
  name               = "role-lambda-${var.project}-${var.environment}"
  assume_role_policy = data.aws_iam_policy_document.policy_rol_lambda.json
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.rol_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

data "aws_iam_policy_document" "lambda_least_privilege" {
  version = "2012-10-17"

  statement {
    sid    = "SQSConsume"
    effect = "Allow"
    actions = [
      "sqs:ReceiveMessage",
      "sqs:DeleteMessage",
      "sqs:GetQueueAttributes"
    ]
    resources = [var.sqs_queue_arn]
  }

  statement {
    sid       = "DynamoDBPutItem"
    effect    = "Allow"
    actions   = ["dynamodb:PutItem"]
    resources = [var.dynamodb_arn]
  }

  statement {
    sid       = "SNSPublish"
    effect    = "Allow"
    actions   = [
      "sns:Publish",
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]
    resources = [var.sns_topic_arn]
  }

  statement {
    sid    = "KMSDecryptGenerateDataKey"
    effect = "Allow"
    actions = [
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]
    resources = [var.arn_kms]
  }
}

resource "aws_iam_role_policy" "lambda_permissions" {
  name   = "policy-lambda-least-privilege-${var.project}-${var.environment}"
  role   = aws_iam_role.rol_lambda.id
  policy = data.aws_iam_policy_document.lambda_least_privilege.json
}

data "archive_file" "zip" {
  type        = "zip"
  source_file = "${path.module}/src/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

resource "aws_lambda_function" "processor" {
  filename         = data.archive_file.zip.output_path
  source_code_hash = data.archive_file.zip.output_base64sha256
  function_name    = "lambda-${var.project}-${var.environment}"
  role             = aws_iam_role.rol_lambda.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.12"
  timeout          = 30

  environment {
    variables = {
      ENVIRONMENT    = var.environment
      DYNAMODB_TABLE = var.dynamodb_name
      SNS_TOPIC_ARN  = var.sns_topic_arn
    }
  }

  tags = {
    Name        = "lambda-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_lambda_event_source_mapping" "sqs_trigger" {
  event_source_arn = var.sqs_queue_arn
  function_name    = aws_lambda_function.processor.arn
  batch_size       = 10
  enabled          = true

  depends_on = [aws_iam_role_policy.lambda_permissions]
}