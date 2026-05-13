terraform {
    
    backend "s3" {
      bucket                      = "fb-terraform-state"
      key                         = "dev/terraform.tfstate"
      region                      = "weur"
      skip_region_validation      = true
      skip_credentials_validation = true
      skip_requesting_account_id  = true
      skip_metadata_api_check     = true
      skip_s3_checksum            = true
      use_lockfile                = true
      encrypt                     = true
    }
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
  name       = "first-bucket-2-2"
}