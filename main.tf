terraform {
  required_version = ">= 1.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5"
    }
  }
}

provider "cloudflare" {
}

resource "cloudflare_r2_bucket" "first_bucket" {
  account_id = var.cloudflare_account_id
  name       = "first-bucket-2-1"
}