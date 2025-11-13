output "service_urls" {
  value = {
    for name, service in google_cloud_run_v2_service.agent : 
    name => service.uri
  }
}
