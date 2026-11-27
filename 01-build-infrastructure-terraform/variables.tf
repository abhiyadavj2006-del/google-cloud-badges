variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
}

variable "region" {
  description = "Region for regional resources"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "Zone for the Compute Engine instance"
  type        = string
  default     = "us-central1-a"
}
