locals {
  project_name = "employee-management"
  environment  = "dev"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "OpenTofu"
  }
}
