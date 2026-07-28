# AWS CloudWatch Alarm & Metric Filter Terraform Module

Terraform module to provision an [AWS CloudWatch Log Metric Filter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/MonitoringLogDataWithMetricFilters.html) along with a corresponding [CloudWatch Metric Alarm](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html). Designed for monitoring log events (such as CIS AWS Foundations Benchmark compliance, error rates, or custom log patterns) and alerting via SNS topics.

## Features

- **Automated Metric Extraction**: Parses CloudWatch Logs using customizable filter patterns and transforms them into actionable CloudWatch metrics.
- **Configurable Alerting**: Triggers alarms based on customizable thresholds, evaluation periods, statistics, and comparison operators.
- **SNS Integration**: Integrates directly with SNS topics (`sns_actions`) to deliver notifications to Slack, PagerDuty, email, or webhook endpoints.
- **Flexible Tagging**: Supports custom tags while automatically assigning a `Name` tag matching the resource name.
- **Fully Backward Compatible**: Preserves existing defaults and resource structures so existing infrastructure modules can upgrade seamlessly without recreation.

---

## Usage

### Basic Usage

```hcl
module "cw_alarm_unauthorized_api" {
  source = "git::[https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v1.0](https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v1.0)"

  name           = "unauthorized-api-calls"
  log_group_name = "/aws/cloudtrail/audit-logs"
  pattern        = '{ ($.errorCode = "*UnauthorizedOperation") \vert{}\vert{} ($.errorCode = "AccessDenied*") }'
  sns_actions    = ["arn:aws:sns:us-east-1:123456789012:security-alerts"]
}

```

### Complete Usage (Custom Metrics & Thresholds)

```hcl
module "cw_alarm_root_login" {
  source = "git::[https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v1.0](https://github.com/virsas/terraform-aws-cw-alarms.git?ref=v1.0)"

  name           = "root-account-usage"
  log_group_name = "/aws/cloudtrail/audit-logs"
  pattern        = '{ $.userIdentity.type = "Root" && $.userIdentity.invokedBy NOT EXISTS && $.eventType != "AwsServiceEvent" }'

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

  tags = {
    Environment = "production"
    Compliance  = "CIS-AWS-1.4"
    ManagedBy   = "terraform"
  }
}

```

---

## Requirements

| Name | Version |
| --- | --- |
|  [terraform](https://www.google.com/search?q=%23requirement_terraform) | >= 1.0 |
|  [aws](https://www.google.com/search?q=%23requirement_aws) | ~> 5.0 |

## Providers

| Name | Version |
| --- | --- |
|  [aws](https://www.google.com/search?q=%23provider_aws) | ~> 5.0 |

## Resources

| Name | Type |
| --- | --- |
| [aws_cloudwatch_log_metric_filter.vss](https://www.google.com/search?q=https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_metric_filter) | resource |
| [aws_cloudwatch_metric_alarm.vss](https://www.google.com/search?q=https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |

---

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
|  [name](https://www.google.com/search?q=%23input_name) | Specifies the name for both the CloudWatch log metric filter and the metric alarm. | `string` | n/a | **yes** |
|  [log_group_name](https://www.google.com/search?q=%23input_log_group_name) | Name of the CloudWatch Logs group to attach the metric filter to. | `string` | n/a | **yes** |
|  [pattern](https://www.google.com/search?q=%23input_pattern) | Valid CloudWatch Logs filter pattern for matching log events. | `string` | n/a | **yes** |
|  [namespace](https://www.google.com/search?q=%23input_namespace) | The destination namespace for the CloudWatch metric. | `string` | `"CISBenchmark"` | no |
|  [sns_actions](https://www.google.com/search?q=%23input_sns_actions) | List of SNS topic ARNs to notify when the alarm transitions into an ALARM state. | `list(string)` | `[]` | no |
|  [metric_value](https://www.google.com/search?q=%23input_metric_value) | The value published to the metric when a filter pattern matches a log event. | `number` | `1` | no |
|  [metric_default_value](https://www.google.com/search?q=%23input_metric_default_value) | The value emitted when no log pattern matches occur during a period. | `number` | `0` | no |
|  [comparison_operator](https://www.google.com/search?q=%23input_comparison_operator) | Arithmetic operation used when comparing the statistic and threshold. | `string` | `"GreaterThanOrEqualToThreshold"` | no |
|  [period](https://www.google.com/search?q=%23input_period) | Period in seconds over which the specified statistic is applied. | `number` | `300` | no |
|  [evaluation_periods](https://www.google.com/search?q=%23input_evaluation_periods) | The number of periods over which data is compared to the specified threshold. | `number` | `1` | no |
|  [threshold](https://www.google.com/search?q=%23input_threshold) | The value against which the specified statistic is compared. | `number` | `1` | no |
|  [statistic](https://www.google.com/search?q=%23input_statistic) | Statistic to apply to the alarm's associated metric (`SampleCount`, `Average`, `Sum`, `Minimum`, `Maximum`). | `string` | `"Sum"` | no |
|  [treat_missing_data](https://www.google.com/search?q=%23input_treat_missing_data) | How the alarm handles missing data points (`missing`, `ignore`, `breaching`, `notBreaching`). | `string` | `"notBreaching"` | no |
|  [tags](https://www.google.com/search?q=%23input_tags) | A map of custom tags to assign to the CloudWatch Metric Alarm resource. | `map(string)` | `{}` | no |

---

## Outputs

| Name | Description |
| --- | --- |
|  [alarm_arn](https://www.google.com/search?q=%23output_alarm_arn) | The Amazon Resource Name (ARN) of the CloudWatch metric alarm. |
|  [alarm_id](https://www.google.com/search?q=%23output_alarm_id) | The ID / name of the CloudWatch metric alarm. |
|  [metric_filter_id](https://www.google.com/search?q=%23output_metric_filter_id) | The ID of the CloudWatch log metric filter. |
|  [tags_all](https://www.google.com/search?q=%23output_tags_all) | A map of tags assigned to the CloudWatch Metric Alarm resource, including default provider tags. |

---

## Examples

Example configurations can be found in the [`examples/`](https://www.google.com/search?q=./examples) directory:

* [Basic Example](https://www.google.com/search?q=./examples/basic)
* [Complete Example](https://www.google.com/search?q=./examples/complete)

---

## License

MIT License. See [LICENSE](https://www.google.com/search?q=./LICENSE) for full details.