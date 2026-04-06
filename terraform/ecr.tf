resource "aws_ecr_repository" "podinfo" {
  name = "gitops-podinfo"
  image_tag_mutability = "MUTABLE"
  
  image_scanning_configuration {
    scan_on_push = true
  }
}