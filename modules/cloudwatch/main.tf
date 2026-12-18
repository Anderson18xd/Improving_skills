resource "aws_cloudwatch_metric_alarm" "cpu" {
  alarm_name                = "CPUUtilization"
  comparison_operator       = "GreaterThanOrEqualToThreshold"
  evaluation_periods        = 2
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/ECS"
  period                    = 300
  statistic                 = "Average"
  threshold                 = 80
  alarm_description         = "This metric monitors ecs cpu utilization"
  alarm_actions = [ var.sns_arn ]
}

resource "aws_cloudwatch_metric_alarm" "http" {
  alarm_name                = "alb-http-5xx-errors"
  comparison_operator       = "GreaterThanOrEqualToThreshold"
  evaluation_periods        = 1
  metric_name               = "HTTPCode_ELB_5XX_Count"
  namespace                 = "AWS/ApplicationELB"
  period                    = 300
  statistic                 = "Sum"
  threshold                 = 5
  alarm_description         = "This metric monitors http elb 5xx count"
  treat_missing_data = "notBreaching"
  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [ var.sns_arn ]
}
