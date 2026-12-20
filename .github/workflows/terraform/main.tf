resource "aws_s3_bucket" "insecure_bucket" {
  bucket = "my-demo-insecure-bucket-2026"
}

resource "aws_s3_bucket_acl" "insecure_acl" {
  bucket = aws_s3_bucket.insecure_bucket.id
  acl    = "public-read"
}