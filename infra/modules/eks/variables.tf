variable "name" {
  description = "Cluster name, e.g. platform-eks-dev."
  type        = string
}

variable "region" {
  description = "AWS region."
  type        = string
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version. Pick a version in standard support."
  type        = string
  default     = "1.31"
}

variable "vpc_cidr" {
  description = "VPC address range."
  type        = string
  default     = "10.10.0.0/16"
}

variable "node_instance_types" {
  description = "Worker node sizes."
  type        = list(string)
  default     = ["t3.large"]
}

variable "node_min" {
  type    = number
  default = 1
}

variable "node_desired" {
  type    = number
  default = 2
}

variable "node_max" {
  type    = number
  default = 4
}

variable "public_endpoint_cidrs" {
  description = "Who may reach the public API endpoint, e.g. [\"203.0.113.10/32\"] (your own IP)."
  type        = list(string)

  validation {
    condition     = length(var.public_endpoint_cidrs) > 0 && !contains(var.public_endpoint_cidrs, "0.0.0.0/0")
    error_message = "Set at least one CIDR and never 0.0.0.0/0."
  }
}

variable "tags" {
  description = "Tags applied to every resource (owner, env, course, cost-center)."
  type        = map(string)
}
