output "configmap_name" {
  description = "Name of the Terraform-managed ConfigMap"
  value       = kubernetes_config_map_v1.terraform_demo.metadata[0].name
}

output "configmap_namespace" {
  description = "Namespace of the Terraform-managed ConfigMap"
  value       = kubernetes_config_map_v1.terraform_demo.metadata[0].namespace
}

output "configmap_id" {
  description = "Identifier of the Terraform-managed ConfigMap"
  value       = kubernetes_config_map_v1.terraform_demo.id
}
