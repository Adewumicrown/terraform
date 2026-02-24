output "project_context" {
  description = "output passed from core module"
  value       = module.core.project_context
}
output "vpc_id" {
  description = "this is the id of the vpc"
  value       = module.vpc.vpc_id
}