output "bucket_name" {
  value = aws_s3_bucket.university.bucket
}

output "storage_endpoint" {
  value = "http://localhost:9000"
}