variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "Central US"
}

variable "env_name" {
  description = "Environment name"
  type        = string
  default     = "lab1"
}