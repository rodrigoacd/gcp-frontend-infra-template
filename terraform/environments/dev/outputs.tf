output "service_urls" {
  value = module.cloud_run.service_urls
}

output "documents_bucket" {
  value = module.rag.documents_bucket
}
