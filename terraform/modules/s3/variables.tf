variable "project" {
  description = "Project name used for resource naming."
  type        = string
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
}

variable "name" {
  description = "Bucket purpose suffix."
  type        = string
}

variable "versioning_enabled" {
  description = "Whether S3 bucket versioning is enabled."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags merged with repository-standard tags."
  type        = map(string)
  default     = {}
}
