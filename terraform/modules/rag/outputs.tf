output "documents_bucket" {
  value = google_storage_bucket.documents.name
}

output "embeddings_bucket" {
  value = google_storage_bucket.embeddings.name
}

output "embedding_api_key_secret" {
  value = google_secret_manager_secret.embedding_api_key.secret_id
}
