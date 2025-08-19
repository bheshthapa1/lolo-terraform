# variables.tf

variable "network_name" {
  description = "Name of the Google Compute Network"
  type        = string
}

variable "subnetwork_name" {
  description = "Name of the Google Compute Subnetwork"
  type        = string
}

variable "subnetwork_cidr" {
  description = "CIDR range for the Google Compute Subnetwork"
  type        = string
}

variable "region" {
  description = "Region where resources will be deployed"
  type        = string
}

variable "private_service_ip_name" {
  description = "Name for the reserved private service IP range"
  type        = string
}



