variable "region" {
  type    = string
  default = "us-east-1"
}

variable "owner" {
  description = "Who owns these resources (shows up in the cost report)."
  type        = string
}

variable "my_ip_cidrs" {
  description = "Your own public IP as a /32, so only you can reach the API server."
  type        = list(string)
}
