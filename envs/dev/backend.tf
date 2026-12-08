# Remote state in S3 with native S3 state locking (Terraform >= 1.10).
# Backend blocks cannot use variables, so edit these values directly.
terraform {
  backend "s3" {
    bucket       = "tfstate-pratham-91827"
    key          = "project1/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
