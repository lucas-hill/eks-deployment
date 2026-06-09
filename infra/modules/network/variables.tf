variable "cluster_name" {
  description = "Name of the EKS cluster; used in resource names and the cluster subnet tags."
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{0,99}$", var.cluster_name))
    error_message = "cluster_name must start with a letter and contain only letters, numbers, and hyphens (max 100 chars)."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC. Size with room for pod IPs — the VPC CNI gives each pod a real VPC address."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block, e.g. 10.0.0.0/16."
  }
}

variable "azs" {
  description = "Availability zones to spread subnets across. EKS requires at least two."
  type        = list(string)

  validation {
    condition     = length(var.azs) >= 2
    error_message = "EKS requires subnets in at least two availability zones."
  }
}

variable "private_subnets" {
  description = "CIDR blocks for the private subnets (nodes and pods). One per AZ."
  type        = list(string)

  validation {
    condition     = length(var.private_subnets) == length(var.azs)
    error_message = "private_subnets must have one CIDR per AZ (length must equal azs)."
  }
}

variable "public_subnets" {
  description = "CIDR blocks for the public subnets (ALB and NAT gateway). One per AZ."
  type        = list(string)

  validation {
    condition     = length(var.public_subnets) == length(var.azs)
    error_message = "public_subnets must have one CIDR per AZ (length must equal azs)."
  }
}

variable "single_nat_gateway" {
  description = "Use one NAT gateway for all private subnets (cheaper) instead of one per AZ (HA)."
  type        = bool
  default     = true
}
