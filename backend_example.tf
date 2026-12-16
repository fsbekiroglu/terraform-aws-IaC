terraform {
  backend "s3" {
    bucket       = "your-terraform-state-bucket"
    key          = "lab13-final-project/dev/terraform.tfstate"
    region       = "eu-north-1"
    profile      = "your-aws-profile"
    encrypt      = true
    use_lockfile = true
  }
}