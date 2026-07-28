Terraform
output "alarm_arn" {
  description = "The Amazon Resource Name (ARN) of the CloudWatch metric alarm."
  value       = aws_cloudwatch_metric_alarm.vss.arn
}

output "alarm_id" {
  description = "The ID / name of the CloudWatch metric alarm."
  value       = aws_cloudwatch_metric_alarm.vss.id
}

output "metric_filter_id" {
  description = "The ID of the CloudWatch log metric filter."
  value       = aws_cloudwatch_log_metric_filter.vss.id
}

output "tags_all" {
  description = "A map of tags assigned to the CloudWatch Metric Alarm resource, including default provider tags."
  value       = aws_cloudwatch_metric_alarm.vss.tags_all
}