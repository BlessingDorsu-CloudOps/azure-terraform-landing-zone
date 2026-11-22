variable "location" {
  description = "The Azure region where resources will be deployed"
  type        = string
  default     = "uksouth"
}

variable "project_name" {
  description = "Prefix used for naming all resources consistently"
  type        = string
  default     = "nhs-landingzone"
}