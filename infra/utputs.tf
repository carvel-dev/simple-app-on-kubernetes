output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "eks_cluster_name" {
  value = aws_eks_cluster.main.name
}

output "github_actions_role_arn" {
  value = aws_iam_role.github_actions_deploy.arn
}