variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "owner" {
  description = "Lowercase; GCP labels allow [a-z0-9_-]."
  type        = string
}

variable "my_ip_cidrs" {
  type = list(string)
}
