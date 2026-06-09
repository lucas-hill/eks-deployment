variable "aws_region" {
  description = "AWS region for the state bucket"
  type        = string
  default     = "us-west-2"
}

variable "aws_profile" {
  description = "AWS SSO/CLI profile to authenticate with"
  type        = string
  default     = "eks-test"
}

variable "name_prefix" {
  description = "Prefix for the state bucket name"
  type        = string
  default     = "eks-test"
}
