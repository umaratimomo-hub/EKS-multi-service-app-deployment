terraform {

  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

data "aws_caller_identity" "test" {}
data "aws_region" "test" {}
resource "aws_s3_bucket" "test" {
  bucket = format("my-tf-test-bucket-%s-%s", data.aws_caller_identity.test.account_id, data.aws_region.test.region)

  tags = {
    Name        = "voting-app"
    Environment = "Dev"
  }
}

# Configure the AWS Provider
provider "aws" {
  region                      = "us-east-1"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  skip_region_validation      = true
}


# output
output "account_id" {
  value = data.aws_caller_identity.test.account_id
}

output "s3_bucket_id" {
  value = aws_s3_bucket.test.id
}
