
terraform {
  required_version = ">= 1.12.0, < 2.0.0"

  # Credentials from AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY
  backend "s3" {
    bucket = "tofu"
    key    = "dependency-track/terraform.tfstate"
    region = "us-east-1"
    endpoints = {
      s3 = "https://obj.kalexlab.xyz"
    }
    use_path_style = true
    use_lockfile   = true

    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
  }

  required_providers {
    dependencytrack = {
      source  = "SolarFactories/dependencytrack"
      version = "1.27.0"
    }
    # Only for vuln data sources, SolarFactories lacks them (issue #252)
    #   ref: https://github.com/SolarFactories/terraform-provider-dependencytrack/issues/252
    dependencytrackv5 = {
      source  = "ottramst/dependencytrack"
      version = "0.7.0"
    }
  }
}

provider "dependencytrack" {
  host = "https://dtrack.kalexlab.xyz"
  key  = var.dependency_track_api_key
}

provider "dependencytrackv5" {
  endpoint = "https://dtrack.kalexlab.xyz"
  api_key  = var.dependency_track_api_key
}
