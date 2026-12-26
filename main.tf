
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

##AWS Provider followed by source hasricorp

provider "aws" {
  region                      = var.aws_region
  access_key                  = "test"
  secret_key                  = "test"
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3       = "http://localhost:4566"
    dynamodb = "http://localhost:4566"
  }
}

##bucket name

resource "aws_s3_bucket" "data_lake" {

  for_each = toset(var.lake_layers)
  bucket   = "${var.project_name}-${each.value}-${var.environment}"


  ##Env- Localstack for conneting with aws simulatenously creating s3 buecket and etc resources 
  tags = {
    Project     = var.project_name
    Environment = var.environment
    Layer       = each.value

  }
}

resource "aws_dynamodb_table" "etl_metadata" {

  name         = "${var.project_name}-etl-tracker-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "pipeline_run_id"

  attribute {
    name = "pipeline_run_id"
    type = "S"
  }

  tags = {

    Project     = var.project_name
    Environment = var.environment
    Purpose     = "ETL-Metadata"
  }
}
