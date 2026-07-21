resource "aws_cloudwatch_log_metric_filter" "vss" {
  name           = var.name
  pattern        = var.pattern
  log_group_name = var.log_group_name

  metric_transformation {
    name          = var.name
    namespace     = var.namespace
    value         = var.metric_value
    default_value = var.metric_default_value
  }
}

resource "aws_cloudwatch_metric_alarm" "vss" {
  alarm_name          = var.name
  alarm_actions       = var.sns_actions

  metric_name         = aws_cloudwatch_log_metric_filter.vss.metric_transformation[0].name
  namespace           = aws_cloudwatch_log_metric_filter.vss.metric_transformation[0].namespace

  comparison_operator = var.comparison_operator
  period              = var.period
  evaluation_periods  = var.evaluation_periods
  threshold           = var.threshold
  statistic           = var.statistic
  treat_missing_data  = var.treat_missing_data

  tags = {
    Name = var.name
  }
}