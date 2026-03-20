# ---------------------------------------------------------
# Terraform - Main Configuration
# Role : Définition des ressources Cloud (BigQuery) en IaC
# ---------------------------------------------------------

terraform {
  required_version = ">= 1.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Dataset pour la couche Staging
resource "google_bigquery_dataset" "staging" {
  dataset_id                  = "green_ledger_staging"
  friendly_name               = "Green Ledger Staging"
  description                 = "Données d'usage énergétique nettoyées"
  location                    = var.region
  delete_contents_on_destroy = true
}

# Dataset pour la couche Marts
resource "google_bigquery_dataset" "marts" {
  dataset_id                  = "green_ledger_marts"
  friendly_name               = "Green Ledger Marts"
  description                 = "Indicateurs d'émissions CO2 certifiés"
  location                    = var.region
  delete_contents_on_destroy = true
}
