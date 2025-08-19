
# Output the private IP address of the instance
output "db_private_ip_address" {
  value       = google_sql_database_instance.dev.private_ip_address
  description = "The private IP address of the Cloud SQL instance."
}

# Output the database name
output "database_name" {
  value       = google_sql_database.default.name
  description = "The name of the database."
}

# Output the database user
output "database_user" {
  value       = google_sql_user.default.name
  description = "The name of the database user."
}

output "database_password" {
  value       = var.database_password
  description = "The password for the database user."
  sensitive   = true
}