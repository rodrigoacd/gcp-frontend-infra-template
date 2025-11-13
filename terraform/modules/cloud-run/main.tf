resource "google_cloud_run_v2_service" "agent" {
  for_each = var.agents
  
  name     = "${each.key}-${var.environment}"
  location = var.region
  project  = var.project_id
  
  template {
    service_account = var.service_account_email
    
    scaling {
      min_instance_count = each.value.min_instances
      max_instance_count = each.value.max_instances
    }
    
    containers {
      image = "${var.artifact_registry_url}/${each.key}:${var.image_tag}"
      
      resources {
        limits = {
          cpu    = each.value.cpu
          memory = each.value.memory
        }
      }
      
      dynamic "env" {
        for_each = merge(var.common_env_vars, each.value.env_vars)
        content {
          name  = env.key
          value = env.value
        }
      }
      
      ports {
        container_port = 8080
      }
    }
  }
  
  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }
}
