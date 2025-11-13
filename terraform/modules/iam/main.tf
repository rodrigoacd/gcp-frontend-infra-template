resource "google_service_account" "agents_runner" {
  account_id   = "agents-runner-${var.environment}"
  display_name = "Service Account for AI Agents (${var.environment})"
  project      = var.project_id
}

resource "google_service_account" "rag_processor" {
  account_id   = "rag-processor-${var.environment}"
  display_name = "Service Account for RAG (${var.environment})"
  project      = var.project_id
}

resource "google_project_iam_member" "agents_runner_roles" {
  for_each = toset([
    "roles/aiplatform.user",
    "roles/storage.objectViewer",
    "roles/secretmanager.secretAccessor",
    "roles/logging.logWriter",
  ])
  
  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.agents_runner.email}"
}

resource "google_project_iam_member" "rag_processor_roles" {
  for_each = toset([
    "roles/aiplatform.user",
    "roles/storage.objectAdmin",
    "roles/documentai.apiUser",
    "roles/discoveryengine.editor",
    "roles/logging.logWriter",
  ])
  
  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.rag_processor.email}"
}
