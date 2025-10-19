#!/bin/bash
set -e

ENV=$1
if [[ -z "$ENV" ]]; then
  echo "Usage: ./deploy.sh <dev|staging|prod>"
  exit 1
fi

echo "Deploying infrastructure with Terraform."
cd terraform
terraform init
terraform apply -var-file="env/${ENV}.tfvars" -auto-approve

DB_HOST=$(terraform output -raw db_endpoint)

echo "Deploying the application with Helm."
cd ../helm
helm upgrade --install app-release ./app-chart \
  --values app-chart/values.yaml \
  --set db.host=$DB_HOST \
  --set db.user="user-$ENV" \
  --set db.password="pass-$ENV"
