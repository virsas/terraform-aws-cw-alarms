# AWS CloudWatch Alarm & Metric Filter Terraform Module

Terraform module to provision an [AWS CloudWatch Log Metric Filter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/MonitoringLogDataWithMetricFilters.html) along with a corresponding [CloudWatch Metric Alarm](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html). Designed for monitoring log events (such as CIS AWS Foundations Benchmark compliance, error rates, or custom log patterns) and alerting via SNS topics.

## Features

- **Automated Metric Extraction**: Parses CloudWatch Logs using customizable filter patterns and transforms them into actionable CloudWatch metrics.
- **Configurable Alerting**: Triggers alarms based on customizable thresholds, evaluation periods, statistics, and comparison operators.
- **SNS Integration**: Integrates directly with SNS topics (`sns_actions`) to deliver notifications to Slack, PagerDuty, email, or webhook endpoints.
- **Automatic Tagging**: Assigns a `Name` tag matching the resource name, and exposes the resolved tag set (including provider default tags) via the `tags_all` output.
- **Fully Backward Compatible**: Preserves existing defaults and resource structures so existing infrastructure modules can upgrade seamlessly without recreation.

---

## Usage

### Basic Usage

```hcl
module "cw_alarm_unauthorized_api" {
  source = "git::https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v3.0"

  name           = "unauthorized-api-calls"
  log_group_name = "/aws/cloudtrail/audit-logs"
  pattern        = "{ ($.errorCode = \"*UnauthorizedOperation\") || ($.errorCode = \"AccessDenied*\") }"
  sns_actions    = ["arn:aws:sns:us-east-1:123456789012:security-alerts"]
}

```

### Complete Usage (Custom Metrics & Thresholds)

```hcl
module "cw_alarm_root_login" {
  source = "git::https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v3.0"

  name           = "root-account-usage"
  log_group_name = "/aws/cloudtrail/audit-logs"
  pattern        = "{ $.userIdentity.type = \"Root\" && $.userIdentity.invokedBy NOT EXISTS && $.eventType != \"AwsServiceEvent\" }"

  namespace            = "CISBenchmark"
  metric_value         = 1
  metric_default_value = 0

  comparison_operator = "GreaterThanOrEqualToThreshold"
  period              = 300
  evaluation_periods  = 1
  threshold           = 1
  statistic           = "Sum"
  treat_missing_data  = "notBreaching"

  sns_actions = [
    "arn:aws:sns:us-east-1:123456789012:security-alerts-high"
  ]

}

```

---

## Requirements

| Name | Version |
|------|------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0, < 7.0 |

## Providers

| Name | Version |
|------|------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0, < 7.0 |

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_log_metric_filter.vss](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_metric_filter) | resource |
| [aws_cloudwatch_metric_alarm.vss](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |

---

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | Specifies the name for both the CloudWatch log metric filter and the metric alarm. | `string` | n/a | yes |
| <a name="input_log_group_name"></a> [log\_group\_name](#input\_log\_group\_name) | Name of the CloudWatch Logs group to attach the metric filter to. | `string` | n/a | yes |
| <a name="input_pattern"></a> [pattern](#input\_pattern) | Valid CloudWatch Logs filter pattern for matching log events. | `string` | n/a | yes |
| <a name="input_namespace"></a> [namespace](#input\_namespace) | The destination namespace for the CloudWatch metric. | `string` | `"CISBenchmark"` | no |
| <a name="input_sns_actions"></a> [sns\_actions](#input\_sns\_actions) | List of SNS topic ARNs to notify when the alarm transitions into an ALARM state. | `list(string)` | `[]` | no |
| <a name="input_metric_value"></a> [metric\_value](#input\_metric\_value) | The value published to the metric when a filter pattern matches a log event. | `number` | `1` | no |
| <a name="input_metric_default_value"></a> [metric\_default\_value](#input\_metric\_default\_value) | The value emitted when no log pattern matches occur during a period. | `number` | `0` | no |
| <a name="input_comparison_operator"></a> [comparison\_operator](#input\_comparison\_operator) | Arithmetic operation used when comparing the statistic and threshold. | `string` | `"GreaterThanOrEqualToThreshold"` | no |
| <a name="input_period"></a> [period](#input\_period) | Period in seconds over which the specified statistic is applied. | `number` | `300` | no |
| <a name="input_evaluation_periods"></a> [evaluation\_periods](#input\_evaluation\_periods) | The number of periods over which data is compared to the specified threshold. | `number` | `1` | no |
| <a name="input_threshold"></a> [threshold](#input\_threshold) | The value against which the specified statistic is compared. | `number` | `1` | no |
| <a name="input_statistic"></a> [statistic](#input\_statistic) | Statistic to apply to the alarm's associated metric (`SampleCount`, `Average`, `Sum`, `Minimum`, `Maximum`). | `string` | `"Sum"` | no |
| <a name="input_treat_missing_data"></a> [treat\_missing\_data](#input\_treat\_missing\_data) | How the alarm handles missing data points (`missing`, `ignore`, `breaching`, `notBreaching`). | `string` | `"notBreaching"` | no |

---

## Outputs

| Name | Description |
|------|------|
| <a name="output_alarm_arn"></a> [alarm\_arn](#output\_alarm\_arn) | The Amazon Resource Name (ARN) of the CloudWatch metric alarm. |
| <a name="output_alarm_id"></a> [alarm\_id](#output\_alarm\_id) | The ID / name of the CloudWatch metric alarm. |
| <a name="output_metric_filter_id"></a> [metric\_filter\_id](#output\_metric\_filter\_id) | The ID of the CloudWatch log metric filter. |
| <a name="output_tags_all"></a> [tags\_all](#output\_tags\_all) | A map of tags assigned to the CloudWatch Metric Alarm resource, including default provider tags. |

---

## License

MIT License. See [LICENSE](LICENSE) for full details.