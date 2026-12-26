variable "aws_region" {
  description = "AWS region for Localstack"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used for bucket and naming tags"
  type        = string
  default     = "unified-marketing-roas"
}

variable "environment" {
  description = "Target deplopyment environment"
  type        = string
  default     = "localstack"
}

variable "lake_layers" {
  description = "data lake storage"
  type        = list(string)
  default     = ["raw", "staging", "curated"]
}
