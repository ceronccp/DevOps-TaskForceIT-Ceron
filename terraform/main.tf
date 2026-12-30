resource "kubernetes_config_map_v1" "terraform_demo" {
  metadata {
    name      = "taskforceit-terraform-demo"
    namespace = var.namespace

    labels = {
      app        = "taskforceit"
      managed_by = "terraform"
      purpose    = "devops-bootcamp"
    }
  }

  data = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "Terraform"
  }
}
