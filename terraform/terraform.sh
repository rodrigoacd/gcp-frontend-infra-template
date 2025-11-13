#!/bin/bash
set -e

GREEN='\033[0;32m'
NC='\033[0m'

if [ -z "$PROJECT_ID" ]; then
    echo "Error: PROJECT_ID no configurado"
    echo "Uso: export PROJECT_ID='mi-proyecto-gcp'"
    exit 1
fi

REGION="${REGION:-us-central1}"

echo -e "${GREEN}[INFO]${NC} Proyecto: $PROJECT_ID"
echo -e "${GREEN}[INFO]${NC} Región: $REGION"

gcloud config set project $PROJECT_ID

APIS=(
    "run.googleapis.com"
    "cloudbuild.googleapis.com"
    "artifactregistry.googleapis.com"
    "aiplatform.googleapis.com"
    "storage.googleapis.com"
    "secretmanager.googleapis.com"
    "iam.googleapis.com"
    "cloudresourcemanager.googleapis.com"
)

for api in "${APIS[@]}"; do
    echo -e "${GREEN}[INFO]${NC} Habilitando $api..."
    gcloud services enable $api --project=$PROJECT_ID
done

TERRAFORM_BUCKET="${PROJECT_ID}-terraform-state"
if ! gsutil ls -b gs://${TERRAFORM_BUCKET} 2>/dev/null; then
    echo -e "${GREEN}[INFO]${NC} Creando bucket..."
    gsutil mb -p $PROJECT_ID -l $REGION gs://${TERRAFORM_BUCKET}
    gsutil versioning set on gs://${TERRAFORM_BUCKET}
fi

REPO="agents-repository"
if ! gcloud artifacts repositories describe $REPO --location=$REGION --project=$PROJECT_ID 2>/dev/null; then
    echo -e "${GREEN}[INFO]${NC} Creando Artifact Registry..."
    gcloud artifacts repositories create $REPO \
        --repository-format=docker \
        --location=$REGION \
        --project=$PROJECT_ID
fi

echo -e "${GREEN}✓${NC} Setup completado"
echo ""
echo "Próximos pasos:"
echo "  cd environments/dev"
echo "  terraform init -backend-config='bucket=${PROJECT_ID}-terraform-state'"
echo "  terraform apply"
