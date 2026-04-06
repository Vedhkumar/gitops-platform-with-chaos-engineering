# output "cluster_name" {
#   description = "The EKS cluste name"
#   value = mod
# }

output "available_zones" {
  description = "Available zones in the region"
  value = data.aws_availability_zones.available_zones.names
}

output "vpc_id" {
  description = "Id Of newly created VPC"
  value = module.vpc.vpc_id
}