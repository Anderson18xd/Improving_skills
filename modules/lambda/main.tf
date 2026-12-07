# 1. Política de confianza para que AWS Lambda asuma el rol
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

# 2. Permisos para logs en CloudWatch
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.rol_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# 3. Política de mínimo privilegio (SQS + DynamoDB + SNS)
data "aws_iam_policy_document" "lambda_least_privilege" {
  version = "2012-10-17"

  # Leer y eliminar mensajes únicamente de la cola SQS principal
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

  # Escribir únicamente en la tabla DynamoDB creada
  statement {
    sid       = "DynamoDBPutItem"
    effect    = "Allow"
    actions   = ["dynamodb:PutItem"]
    resources = [var.dynamodb_arn]
  }

  # Publicar únicamente en el tópico SNS creado
  statement {
    sid       = "SNSPublish"
    effect    = "Allow"
    actions   = ["sns:Publish"]
    resources = [var.sns_topic_arn]
  }
}

resource "aws_iam_role_policy" "lambda_permissions" {
  name   = "policy-lambda-least-privilege-${var.project}-${var.environment}"
  role   = aws_iam_role.rol_lambda.id
  policy = data.aws_iam_policy_document.lambda_least_privilege.json
}

# 4. Empaquetado dinámico del archivo Python
data "archive_file" "zip" {
  type        = "zip"
  source_file = "${path.module}/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

# 5. Función AWS Lambda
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

# 6. Disparador SQS -> Lambda (Event Source Mapping)
resource "aws_lambda_event_source_mapping" "sqs_trigger" {
  event_source_arn = var.sqs_queue_arn
  function_name    = aws_lambda_function.processor.arn
  batch_size       = 10
  enabled          = true

  depends_on = [aws_iam_role_policy.lambda_permissions]
}