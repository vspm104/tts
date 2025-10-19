# Kubernetes and Database Deployment with Terraform, Helm, and GitHub Actions for SAP test task

This project automates the deployment of a Kubernetes-based application and its dedicated PostgreSQL database using Terraform and Helm. It supports multiple environments (dev, staging, prod) and integrates with Istio service mesh. Deployment is triggered via GitHub Actions.

## Features

- Deploys application to Kubernetes using Helm
- Provisions PostgreSQL database in a private AWS subnet via Terraform
- Supports environment-specific configuration
- Includes Istio `ServiceEntry` for external DB access
- CI/CD pipeline powered by GitHub Actions

## Prerequisites

- AWS account with access keys
- Configured Kubernetes cluster with Istio
- VPC peering between database VPC and Kubernetes VPC
- GitHub repository with secrets:
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY`

## Deployment

To deploy manually via GitHub Actions:

1. Go to the **Actions** tab in your GitHub repository
2. Select **Deploy to Kubernetes**
3. Choose the environment (`dev`, `staging`, or `prod`)
4. Click **Run workflow**

