variable "name" {
  description = "The name for the filter and alarm."
  type        = string
}

variable "log_group_name" {
  description = "The log group to monitor."
  type        = string
}

variable "pattern" {
  description = "The CloudWatch Logs filter pattern."
  type        = string
}

variable "namespace" {
  type    = string
  default = "CISBenchmark"
}

variable "sns_actions" {
  type    = list(string)
  default = []
}

# --- Metric Transformation ---
variable "metric_value" {
  description = "The value to publish to the metric when a filter pattern matches a log event."
  type        = number
  default     = 1
}

variable "metric_default_value" {
  description = "The value to emit when a filter pattern does not match a log event."
  type        = number
  default     = 0
}

# --- Alarm Logic ---
variable "comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "period" {
  type    = number
  default = 300
}

variable "evaluation_periods" {
  type    = number
  default = 1
}

variable "threshold" {
  type    = number
  default = 1
}

variable "statistic" {
  type    = string
  default = "Sum"
}

variable "treat_missing_data" {
  type    = string
  default = "notBreaching"
}