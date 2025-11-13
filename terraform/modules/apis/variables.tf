variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "apis" {
  description = "APIs a habilitar"
  type        = list(string)
  default = [
    "run.googleapis.com",
    "cloudbuild.googleapis.com",
    "artifactregistry.googleapis.com",
    "aiplatform.googleapis.com",
    "storage.googleapis.com",
    "secretmanager.googleapis.com",
    "iam.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "compute.googleapis.com",
    "vpcaccess.googleapis.com",
    "documentai.googleapis.com",
    "discoveryengine.googleapis.com",
  ]
}
