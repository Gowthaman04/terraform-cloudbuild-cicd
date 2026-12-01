variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "sowndharyaproject"
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-b"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
