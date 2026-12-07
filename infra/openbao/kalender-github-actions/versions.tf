terraform {
  required_version = ">= 1.5.0"

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "vault" {
  # VAULT_ADDR and VAULT_TOKEN are supplied by the operator's environment.
  # Keep the administrative token out of Terraform files and state.
}

provider "github" {
  owner = var.github_owner
  # GITHUB_TOKEN is supplied by the operator's environment.
}
