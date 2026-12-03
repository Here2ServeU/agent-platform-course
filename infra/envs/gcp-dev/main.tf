terraform {
  required_version = ">= 1.10.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.14"
    }
  }
  backend "gcs" {}
}

provider "google" {
  project        = var.project_id
  region         = var.region
  default_labels = local.labels
}

locals {
  labels = {
    owner       = var.owner
    environment = "dev"
    course      = "agent-platform"
    managed-by  = "terraform"
  }
}

module "gke" {
  source                  = "../../modules/gke"
  name                    = "platform-gke-dev"
  project_id              = var.project_id
  region                  = var.region
  zone                    = "${var.region}-a"
  master_authorized_cidrs = var.my_ip_cidrs
  labels                  = local.labels
}

output "kubeconfig_command" {
  value = module.gke.kubeconfig_command
}
