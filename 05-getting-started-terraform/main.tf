# Getting Started with Terraform for Google Cloud
#
# The Terraform workflow:
#   terraform init     - download the provider plugins
#   terraform plan     - preview what will change (no changes made)
#   terraform apply    - create/update the real resources
#   terraform destroy  - delete everything this config manages
#
# State: Terraform keeps a state file (terraform.tfstate) recording which
# real resources map to which blocks below. Never edit state by hand, and
# never commit it — keep it in a remote backend for real projects.

terraform {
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

# A Cloud Storage bucket — object storage, created as code.
resource "google_storage_bucket" "static_assets" {
  name     = "${var.project_id}-static-assets"
  location = var.region

  uniform_bucket_level_access = true
}

# A small Compute Engine VM.
resource "google_compute_instance" "default" {
  name         = "terraform-vm"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}

variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

output "bucket_name" {
  value = google_storage_bucket.static_assets.name
}
