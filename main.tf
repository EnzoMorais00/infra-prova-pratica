terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.4.0"
}

provider "aws" {
  region                      = var.aws_region
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_requesting_account_id  = true

  endpoints {
    s3  = "http://localhost:4566"
    iam = "http://localhost:4566"
  }

  s3_use_path_style = true
}


resource "aws_s3_bucket" "app_bucket" {
  bucket        = var.bucket_name
  force_destroy = true
}

resource "aws_iam_user" "app_user" {
  name = "infra-prova-user"
}

output "bucket_name" {
  value = aws_s3_bucket.app_bucket.id
}

output "iam_user" {
  value = aws_iam_user.app_user.name
}
