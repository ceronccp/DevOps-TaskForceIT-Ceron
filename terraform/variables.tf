variable "namespace" {
  description = "Kubernetes namespace for TaskForceIT resources"
  type        = string
  default     = "taskforceit"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "project_name" {
  description = "Project identification"
  type        = string
  default     = "DevOps-TaskForceIT-Ceron"
}
