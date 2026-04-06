data "aws_availability_zones" "available_zones" {
    region = var.aws_region
}

locals {
  azs = slice(data.aws_availability_zones.available_zones.names, 0, 2)
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.6.0"

  name = "${var.cluster_name}-vpc"
  cidr = var.vpc_cidr

  azs             = local.azs
  private_subnets = [for k, v in local.azs: cidrsubnet(var.vpc_cidr, 4, k)]
  public_subnets  = [for k, v in local.azs: cidrsubnet(var.vpc_cidr, 4, k + 10 )]

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_hostnames = true

  enable_vpn_gateway = true

}