output "agents_runner_email" {
  value = google_service_account.agents_runner.email
}

output "rag_processor_email" {
  value = google_service_account.rag_processor.email
}
