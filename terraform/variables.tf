variable "bucket_name" {
  description = "Nom du bucket universitaire"
  type        = string
  default     = "university-documents"
}

variable "access_key" {
  description = "Identifiant MinIO"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Mot de passe MinIO"
  type        = string
  sensitive   = true
}
