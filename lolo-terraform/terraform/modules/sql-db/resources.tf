# Define the SQL Database instance
resource "google_sql_database_instance" "dev" {
  name             = var.instance_name
  region           = var.REGION
  database_version = "POSTGRES_14"
  settings {
    database_flags {
      name  = "log_connections"
      value = "on"
    }
    database_flags {
      name  = "log_min_error_statement"
      value = "error"
    }
    tier = "db-custom-2-7680"
    ip_configuration {
      ipv4_enabled    = false
      private_network = "projects/${var.project_id}/global/networks/${var.network_name}"
    }
  }
  deletion_protection = false
}

# Define the database within the instance
resource "google_sql_database" "default" {
  name     = var.db_name
  instance = google_sql_database_instance.dev.name
}

# Define the user with a strong password
resource "google_sql_user" "default" {
  name     = var.db_user
  instance = google_sql_database_instance.dev.name
  password = var.database_password
}