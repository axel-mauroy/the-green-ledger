variable "project_id" {
  description = "Identifiant du projet Google Cloud"
  type        = string
}

variable "region" {
  description = "Région de déploiement (ex: europe-west9)"
  type        = string
  default     = "europe-west9"
}
