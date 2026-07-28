variable "name" {
  description = "Specifies the name for both the CloudWatch log metric filter and the metric alarm."
  type        = string

  validation {
    condition     = length(var.name) > 0
    error_message = "The name variable must not be empty."
  }
}

variable "log_group_name" {
  description = "Name of the CloudWatch Logs group to attach the metric filter to."
  type        = string

  validation {
    condition     = length(var.log_group_name) > 0
    error_message = "The log_group_name variable must not be empty."
  }
}

variable "pattern" {
  description = "Valid CloudWatch Logs filter pattern for matching log events."
  type        = string
}

variable "namespace" {
  description = "The destination namespace for the CloudWatch metric. Defaults to 'CISBenchmark'."
  type        = string
  default     = "CISBenchmark"
}

variable "sns_actions" {
  description = "List of ARNs for SNS topics to notify when the alarm transitions into an ALARM state. Defaults to empty list."
  type        = list(string)
  default     = []
}

# --- Metric Transformation ---
variable "metric_value" {
  description = "The value to publish to the metric when a filter pattern matches a log event. Defaults to 1."
  type        = number
  default     = 1
}

variable "metric_default_value" {
  description = "The value to emit when a filter pattern does not match a log event during a period. Defaults to 0."
  type        = number
  default     = 0
}

# --- Alarm Logic ---
variable "comparison_operator" {
  description = "Arithmetic operation used when comparing the statistic and threshold. Defaults to 'GreaterThanOrEqualToThreshold'."
  type        = string
  default     = "GreaterThanOrEqualToThreshold"

  validation {
    condition = contains([
      "GreaterThanOrEqualToThreshold",
      "GreaterThanThreshold",
      "LessThanThreshold",
      "LessThanOrEqualToThreshold",
      "LessThanLowerOrGreaterThanUpperThreshold",
      "LessThanLowerThreshold",
      "GreaterThanUpperThreshold"
    ], var.comparison_operator)
    error_message = "Invalid comparison_operator provided."
  }
}

variable "period" {
  description = "The period in seconds over which the specified statistic is applied. Defaults to 300."
  type        = number
  default     = 300
}

variable "evaluation_periods" {
  description = "The number of periods over which data is compared to the specified threshold. Defaults to 1."
  type        = number
  default     = 1
}

variable "threshold" {
  description = "The value against which the specified statistic is compared. Defaults to 1."
  type        = number
  default     = 1
}

variable "statistic" {
  description = "The statistic to apply to the alarm's associated metric. Defaults to 'Sum'."
  type        = string
  default     = "Sum"

  validation {
    condition     = contains(["SampleCount", "Average", "Sum", "Minimum", "Maximum"], var.statistic)
    error_message = "Valid values for statistic are 'SampleCount', 'Average', 'Sum', 'Minimum', and 'Maximum'."
  }
}

variable "treat_missing_data" {
  description = "Sets how this alarm handles missing data points. Defaults to 'notBreaching'."
  type        = string
  default     = "notBreaching"

  validation {
    condition     = contains(["missing", "ignore", "breaching", "notBreaching"], var.treat_missing_data)
    error_message = "Valid values for treat_missing_data are 'missing', 'ignore', 'breaching', and 'notBreaching'."
  }
}