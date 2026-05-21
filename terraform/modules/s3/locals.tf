locals {
  bucket_name = "${var.project}-${var.environment}-${var.name}"

  common_tags = merge(
    {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    },
    var.tags
  )
}
