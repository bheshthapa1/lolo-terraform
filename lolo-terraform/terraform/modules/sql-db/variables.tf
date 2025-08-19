variable "REGION" {
  description = "The region where the SQL instance will be deployed"
  type        = string
  default     = "us-east1"
}

variable "network_name" {
  description = "The name of the private network"
  type        = string
  default     = "default-network" # or specify your default network name
}

variable "instance_name" {
  description = "The name of the SQL instance."
  type        = string
  default     = "postgres-instance"
}

variable "db_name" {
  description = "The name of the database."
  type        = string
  default     = "postgres"
}

variable "db_user" {
  description = "The name of the database user."
  type        = string
  default     = "postgres"
}

variable "database_password" {
  description = "The password for the postgres user."
  type        = string
  sensitive   = true
}

variable "project_id" {
  description = "ID of the Project"
  type        = string
}