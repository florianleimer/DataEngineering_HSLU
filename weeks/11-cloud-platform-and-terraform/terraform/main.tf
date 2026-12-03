terraform {
  required_version = ">= 1.11.4, < 2.0.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.44.0"
    }
  }
}

# Use the service-account JSON key via GOOGLE_APPLICATION_CREDENTIALS (Part 2).
provider "google" {
  project = "dengtaxi-515915"
}

resource "google_storage_bucket" "raw_taxi" {
  # TODO: use a globally unique name, e.g. YOUR_PROJECT_ID-taxi-raw.
  name                        = "dengtaxi-515915-raw"
  location                    = "EU"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
}

resource "google_bigquery_dataset" "taxi_analytics" {
  dataset_id = "dengtaxi_515915_analytics"
  location   = "EU"
}
