variable "project_id" {
  type        = string
  description = "GCP project ID where the bucket will be created."
}

variable "region" {
  type        = string
  description = "GCP region/location for the storage bucket."
  default     = "us-central1"
}
