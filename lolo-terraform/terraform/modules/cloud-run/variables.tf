# variables.tf

variable "be_service_name" {
  description = "Name of the backend Cloud Run service"
  type        = string
}

variable "fe_service_name" {
  description = "Name of the frontend Cloud Run service"
  type        = string
}

variable "fe_image" {
  description = "Name of the frontend image"
  type        = string
}

variable "be_image" {
  description = "Name of the backend image"
  type        = string
}

variable "REGION" {
  description = "Region where the Cloud Run service will be deployed"
  type        = string
}

variable "service_account_id" {
  description = "ID of the service account for the Cloud Run service"
  type        = string
}

variable "project_id" {
  description = "ID of the Project"
  type        = string
}

variable "network_name" {
  description = "Name of the Google Compute Network"
  type        = string
}

variable "subnetwork_name" {
  description = "Name of the Google Compute Subnetwork"
  type        = string
}

variable "database_password" {
  description = "The password for the postgres user."
  type        = string
  sensitive   = true
}

variable "database_user" {
  description = "the postgres user."
  type        = string
  sensitive   = true
}

variable "db_private_ip_address" {
  description = "The private IP address of the Cloud SQL database instance."
  type        = string
}

variable "database_name" {
  description = "The name of the database."
  type        = string
  default     = "postgres"
}