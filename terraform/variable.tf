variable "aws_region" {
  description = "AWS region where the infrastructure will be provisioned."
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "The name of our EKS Kubernetes cluster."
  type        = string
  default     = "gitops-chaos-cluster"
}

variable "vpc_cidr" {
  description = "The IP address range for our entire Virtual Private Cloud (VPC)."
  type        = string
  default     = "10.0.0.0/16"
}

