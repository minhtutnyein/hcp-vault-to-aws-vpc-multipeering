terraform {
  required_providers {
    hcp = {
      source  = "hashicorp/hcp"
      version = "0.110.0"
    }
  }
}

provider "hcp" {
  project_id    = var.hcp_project_id
  client_id     = var.hcp_client_id
  client_secret = var.hcp_client_secret
}