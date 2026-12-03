variable "subscription_id" {
  type = string
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "owner" {
  type = string
}

variable "admin_group_object_ids" {
  description = "Your own Entra ID group for cluster admins."
  type        = list(string)
}

variable "my_ip_cidrs" {
  type = list(string)
}
