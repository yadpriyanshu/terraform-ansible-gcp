terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.49.1"
    }
  }
  backend "gcs" {
    bucket  = "devops-prj-464016-assets-7a74391e"
    prefix  = "terraform/state"
  }
}


provider "google" {
  project     = var.project_id
  region      = var.region
  zone        = var.zone
  credentials = file(var.credentials_file) # local only; in CI use ADC
}