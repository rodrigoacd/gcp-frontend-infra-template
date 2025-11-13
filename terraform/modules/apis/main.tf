resource "google_project_service" "apis" {
  for_each = toset(var.apis)
  
  project = var.project_id
  service = each.value
  
  disable_on_destroy = false
  
  timeouts {
    create = "30m"
    update = "40m"
  }
}

resource "time_sleep" "wait_for_apis" {
  depends_on = [google_project_service.apis]
  create_duration = "60s"
}
