# GCP Frontend Infra Template

Template de infraestructura en GCP para equipos de desarrollo trabajando con Agentes IA.

## 🚀 Características

- **Cloud Run**: Servicios serverless para agentes
- **RAG**: Integración con Vector Search y Vertex AI
- **Multi-ambiente**: Desarrollo, QA y Producción
- **CI/CD**: Pipeline automatizado con Cloud Build
- **IAM**: Configuración de permisos y service accounts

## 📋 Prerequisitos

- GCP Project ID
- `gcloud` CLI instalado
- Terraform >= 1.0
- Permisos de Owner o Editor

## 🚦 Quick Start

```bash
# 1. Configurar variables
export PROJECT_ID="tu-project-id"
export REGION="us-central1"

# 2. Setup inicial
cd terraform
./terraform.sh

# 3. Desplegar DEV
cd environments/dev
terraform init -backend-config="bucket=${PROJECT_ID}-terraform-state"
terraform apply

# 4. Build y deploy agentes
gcloud builds submit --config cloudbuild/cloudbuild.yaml
```

## 📦 Agentes Incluidos

- **agent-example**: Agente básico
- **agent-rag**: Agente con RAG

## 🔄 CI/CD Pipeline

- `develop` → DEV
- `qa` → QA  
- `main` → PROD

## 🤝 Maintainer

Rodrigo (rodrigo.acd@gmail.com)

## 📄 Licencia

MIT License
