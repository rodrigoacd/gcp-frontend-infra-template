resource "google_storage_bucket" "documents" {
  name          = "${var.project_id}-documents-${var.environment}"
  location      = var.region
  project       = var.project_id
  force_destroy = var.environment != "prod"
  
  uniform_bucket_level_access = true
  
  versioning {
    enabled = true
  }
}

resource "google_storage_bucket" "embeddings" {
  name          = "${var.project_id}-embeddings-${var.environment}"
  location      = var.region
  project       = var.project_id
  force_destroy = var.environment != "prod"
  
  uniform_bucket_level_access = true
}

resource "google_secret_manager_secret" "embedding_api_key" {
  secret_id = "embedding-api-key-${var.environment}"
  project   = var.project_id
  
  replication {
    auto {}
  }
}
