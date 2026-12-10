terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = var.access_key
  secret_key                  = var.secret_key
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_region_validation      = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true

  endpoints {
    s3 = "http://localhost:9000"
  }
}

#checkov:skip=CKV2_AWS_62:Event notifications are not configured in this local MinIO lab environment
#checkov:skip=CKV_AWS_145:Default AWS KMS key management is omitted in local Docker MinIO setup
#checkov:skip=CKV_AWS_144:Cross-region replication is not applicable to single-node local MinIO
#checkov:skip=CKV_AWS_18:Bucket access logging target is omitted in local MinIO lab
#checkov:skip=CKV2_AWS_61:Lifecycle configuration state confirmation times out on local MinIO
#checkov:skip=CKV2_AWS_6:PutPublicAccessBlock returns MalformedXML on local MinIO
resource "aws_s3_bucket" "university" {
  bucket = var.bucket_name
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.university.id

  versioning_configuration {
    status = "Enabled"
  }
}