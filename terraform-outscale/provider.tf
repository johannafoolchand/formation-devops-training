terraform {
  required_version = ">= 1.5.0"

  required_providers {
    outscale = {
      source  = "outscale/outscale"
      version = "~> 0.12"
    }
  }

  backend "s3" {}
}

provider "outscale" {
  access_key_id = var.access_key
  secret_key_id = var.secret_key
  region        = var.region
}
