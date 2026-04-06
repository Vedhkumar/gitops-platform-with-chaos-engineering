terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

    backend "s3" {
    bucket = "terraform-state-vedhkumar"
    key    = "gitops-chaos-engineering-tfstate/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = "GitOps-Chaos-Platform"
      ManagedBy = "Terraform"
    }
  }
}