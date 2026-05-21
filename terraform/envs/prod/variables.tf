variable "aws_region" {
  description = "AWS region for the environment."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name."
  type        = string
  default     = "platform-ai-demo"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "prod"
}

variable "tags" {
  description = "Additional environment tags."
  type        = map(string)
  default = {
    Owner      = "platform-engineering"
    Compliance = "internal"
  }
}
