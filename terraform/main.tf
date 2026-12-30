resource "kubernetes_config_map_v1" "terraform_demo" {
  metadata {
    name      = "taskforceit-terraform-demo"
    namespace = "taskforceit"

    labels = {
      app        = "taskforceit"
      managed_by = "terraform"
      purpose    = "devops-bootcamp"
    }
  }

  data = {
    project     = "DevOps-TaskForceIT-Ceron"
    environment = "development"
    managed_by  = "Terraform"
  }
}
