terraform {
  backend "s3" {
    bucket       = "eks-test-tfstate-484010151506"
    key          = "dev/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
    profile      = "eks-test"
  }
}
