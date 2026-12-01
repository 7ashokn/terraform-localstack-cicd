terraform {
  backend "s3" {
    bucket                      = "tf-state-bucket"
    key                         = "prod/terraform.tfstate"
    region                      = "ap-south-1"
    dynamodb_table              = "tf-state-lock"
    encrypt                     = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    force_path_style            = true

    endpoints = {
      s3       = "http://localhost:4566"
      dynamodb = "http://localhost:4566"
    }
  }
}
