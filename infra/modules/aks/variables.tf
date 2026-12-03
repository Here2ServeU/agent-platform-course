variable "name" {
  description = "Cluster name, e.g. platform-aks-dev."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version. null = the region default."
  type        = string
  default     = null
}

variable "node_vm_size" {
  type    = string
  default = "Standard_D2s_v5"
}

variable "node_min" {
  type    = number
  default = 1
}

variable "node_max" {
  type    = number
  default = 3
}

variable "admin_group_object_ids" {
  description = "Entra ID groups that get cluster admin. Synthetic in examples."
  type        = list(string)
  default     = []
}

variable "api_server_authorized_ip_ranges" {
  description = "Who may reach the API server, e.g. [\"203.0.113.10/32\"] (your own IP)."
  type        = list(string)

  validation {
    condition     = length(var.api_server_authorized_ip_ranges) > 0
    error_message = "Set at least one CIDR; an open API server is not allowed."
  }
}

variable "tags" {
  type = map(string)
}
