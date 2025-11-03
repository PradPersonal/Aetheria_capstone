terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.19.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ca-central-1"
  profile = "default"
}