terraform {
  required_version = ">= 1.0"
  
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.9"
    }
  }
  
  backend "gcs" {
    prefix = "prod/state"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

data "google_project" "project" {
  project_id = var.project_id
}

locals {
  environment           = "dev"
  cloud_build_sa        = "${data.google_project.project.number}@cloudbuild.gserviceaccount.com"
  artifact_registry_url = "${var.region}-docker.pkg.dev/${var.project_id}/agents-repository"
  
  agents = {
    agent-example = {
      min_instances = 1
      max_instances = 10
      cpu           = "1"
      memory        = "512Mi"
      env_vars = {
        ENVIRONMENT = "dev"
        LOG_LEVEL   = "DEBUG"
      }
    }
    agent-rag = {
      min_instances = 1
      max_instances = 10
      cpu           = "2"
      memory        = "1Gi"
      env_vars = {
        ENVIRONMENT      = "dev"
        LOG_LEVEL        = "DEBUG"
        RAG_ENABLED      = "true"
        DOCUMENTS_BUCKET = module.rag.documents_bucket
      }
    }
  }
}

module "apis" {
  source     = "../../modules/apis"
  project_id = var.project_id
}

module "iam" {
  source         = "../../modules/iam"
  project_id     = var.project_id
  environment    = local.environment
  cloud_build_sa = local.cloud_build_sa
  depends_on     = [module.apis]
}

module "rag" {
  source                    = "../../modules/rag"
  project_id                = var.project_id
  region                    = var.region
  environment               = local.environment
  rag_service_account_email = module.iam.rag_processor_email
  depends_on                = [module.apis]
}

module "cloud_run" {
  source                = "../../modules/cloud-run"
  project_id            = var.project_id
  region                = var.region
  environment           = local.environment
  service_account_email = module.iam.agents_runner_email
  artifact_registry_url = local.artifact_registry_url
  image_tag             = var.image_tag
  agents                = local.agents
  common_env_vars = {
    PROJECT_ID  = var.project_id
    ENVIRONMENT = local.environment
  }
  depends_on = [module.iam, module.rag]
}
