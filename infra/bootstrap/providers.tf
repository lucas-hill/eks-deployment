terraform {
  required_version = ">= 1.11" # use_lockfile is GA from 1.11

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0" # loose for a sandbox; pin tighter (~> 6.0) in real projects
    }
  }
  # No backend block on purpose — the bootstrap uses LOCAL state.
}

provider "aws" {
  region  = "us-west-2" # match your CLI default region
  profile = "eks-test"  # or omit this and `export AWS_PROFILE=eks-test`

  default_tags {
    tags = {
      Project    = "aws-eks-test"
      ManageedBy = "Terraform"
      Owner      = "eks-test"
      Purpose    = "tf-state-backend"
    }
  }
}
