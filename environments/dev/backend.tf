# environments/dev/backend.tf
terraform {
  backend "s3" {
    bucket       = "my-org-tfstate-mumbai"
    key          = "tf-app/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}