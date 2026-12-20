mkdir -p terraform
cat << 'EOF' > terraform/main.tf
resource "aws_s3_bucket" "insecure_bucket" {
  bucket = "my-demo-insecure-bucket-2026"
}

resource "aws_s3_bucket_acl" "insecure_acl" {
  bucket = aws_s3_bucket.insecure_bucket.id
  acl    = "private"
}
EOF