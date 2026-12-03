terraform {
  required_version = ">= 1.10.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.80"
    }
  }
  # Partial config: values come from backend.hcl (see backend.hcl.example).
  backend "s3" {}
}

provider "aws" {
  region = var.region
  default_tags {
    tags = local.tags
  }
}

locals {
  tags = {
    owner       = var.owner
    environment = "dev"
    course      = "agent-platform"
    managed-by  = "terraform"
  }
}

module "eks" {
  source                = "../../modules/eks"
  name                  = "platform-eks-dev"
  region                = var.region
  public_endpoint_cidrs = var.my_ip_cidrs
  tags                  = local.tags
}

output "kubeconfig_command" {
  value = module.eks.kubeconfig_command
}
