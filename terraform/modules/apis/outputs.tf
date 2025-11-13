output "enabled_apis" {
  description = "APIs habilitadas"
  value       = [for api in google_project_service.apis : api.service]
}

output "apis_ready" {
  value = time_sleep.wait_for_apis.id
}
