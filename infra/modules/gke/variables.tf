variable "name" {
  description = "Cluster name, e.g. platform-gke-dev."
  type        = string
}

variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "zone" {
  description = "A zonal cluster keeps the course cheap. Use the region for a regional (prod) cluster."
  type        = string
}

variable "subnet_cidr" {
  type    = string
  default = "10.20.0.0/20"
}

variable "pods_cidr" {
  type    = string
  default = "10.24.0.0/14"
}

variable "services_cidr" {
  type    = string
  default = "10.28.0.0/20"
}

variable "node_machine_type" {
  type    = string
  default = "e2-standard-2"
}

variable "node_min" {
  type    = number
  default = 1
}

variable "node_max" {
  type    = number
  default = 3
}

variable "master_authorized_cidrs" {
  description = "Who may reach the control plane, e.g. [\"203.0.113.10/32\"] (your own IP)."
  type        = list(string)

  validation {
    condition     = length(var.master_authorized_cidrs) > 0
    error_message = "Set at least one CIDR; an open control plane is not allowed."
  }
}

variable "deletion_protection" {
  description = "False for the course so teardown works; true for prod."
  type        = bool
  default     = false
}

variable "labels" {
  description = "GCP labels (lowercase keys and values) on every resource."
  type        = map(string)
}
