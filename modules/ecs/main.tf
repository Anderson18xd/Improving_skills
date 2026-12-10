resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.project}-${var.environment}"
  retention_in_days = 7

  tags = {
    Name        = "ecs-logs-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_ecs_cluster" "ecs" {
  name = "ecs-${var.project}-${var.environment}"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = {
    Name        = "ecs-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_ecs_service" "ecs" {
  name            = "${var.project}-${var.environment}-service"
  launch_type     = "FARGATE"
  cluster         = aws_ecs_cluster.ecs.id
  task_definition = aws_ecs_task_definition.ecs.arn
  desired_count   = 2

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [aws_security_group.sg_ecs.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.arn_target_group
    container_name   = "app"
    container_port   = 80
  }
}

resource "aws_security_group" "sg_ecs" {
  name        = "ecs-sg-${var.project}-${var.environment}-service"
  description = "Allow sg alb traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "ecs-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

#trivy:ignore:AVD-AWS-107
resource "aws_vpc_security_group_ingress_rule" "allow_alb_ipv4" {
  security_group_id            = aws_security_group.sg_ecs.id
  referenced_security_group_id = var.sg_alb
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

#trivy:ignore:AVD-AWS-104
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.sg_ecs.id
  #trivy:ignore:AVD-AWS-104
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_ecs_task_definition" "ecs" {
  family                   = "${var.project}-${var.environment}"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 1024
  memory                   = 2048
  execution_role_arn       = aws_iam_role.ecs_role.arn

  container_definitions = jsonencode([
    {
      name      = "app"
      image     = var.url_ecr
      cpu       = 1024
      memory    = 2048
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
          protocol      = "tcp"
        }
      ]
      secrets = [
        {
          name      = "APP_SECRET"
          valueFrom = var.arn_sec_man
        },
        {
          name      = "APP_ENV"
          valueFrom = var.arn_ssm
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.ecs.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }
}

data "aws_iam_policy_document" "ecs_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ecs_role" {
  name               = "${var.project}-${var.environment}-ecs-execution-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_assume_role.json
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_standard" {
  role       = aws_iam_role.ecs_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

data "aws_iam_policy_document" "ecs_secrets_access" {
  statement {
    sid    = "AllowReadSpecificSSMParameter"
    effect = "Allow"
    actions = [
      "ssm:GetParameters",
      "ssm:GetParameter"
    ]
    resources = [
      var.arn_ssm
    ]
  }

  statement {
    sid    = "AllowReadSpecificSecret"
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      var.arn_sec_man
    ]
  }
}

resource "aws_iam_role_policy" "ecs_secrets_access" {
  name   = "${var.project}-${var.environment}-ecs-secrets-policy"
  role   = aws_iam_role.ecs_role.id
  policy = data.aws_iam_policy_document.ecs_secrets_access.json
}