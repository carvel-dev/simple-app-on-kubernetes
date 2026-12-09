# variables.tf
variable "aws_region" {
  type        = string
  default     = "us-east-2"
  description = "Región de AWS para ECR y EKS"
}

variable "project_name" {
  type        = string
  default     = "simple-app-carvel"
  description = "Prefijo base para recursos"
}

variable "eks_version" {
  type        = string
  default     = "1.32"
  description = "Versión de Kubernetes para Amazon EKS"
}

variable "node_instance_type" {
  type        = string
  default     = "t3.small"
  description = "Tipo de instancia EC2 para los worker nodes"
}

variable "subnet_ids" {
  type        = list(string)
  default     = [
  "subnet-01b1b72bd44998780",
  "subnet-0c4156fa1ccf13b90"
]
  description = "Al menos 2 subredes en distintas zonas de disponibilidad"
}

variable "github_repo" {
  type        = string
  default     = "AliceeLiiddell/simple-app-on-kubernetes"
  description = "Formato owner/repo, por ejemplo: tu-usuario/simple-app-on-kubernetes"
}

variable "github_branch" {
  type        = string
  default     = "main"
  description = "Rama autorizada para asumir el rol vía OIDC"
}