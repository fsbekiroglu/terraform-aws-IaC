provider "aws" {
  region  = "eu-north-1"
  profile = "terraform-lab"
  default_tags {
    tags = {
      Environment = "dev"
      Project     = "AWS Nginx EC2 Instance"
      ManagedBy   = "terraform"
    }
  }
}