resource "google_cloud_run_v2_service" "frontend_app" {
  name     = var.fe_service_name
  location = var.REGION
  template {
    containers {
      name = "lolo-frontend"
      ports {
        container_port = 8080
      }
      image = var.fe_image
      resources {
        limits = {
          cpu    = "2"
          memory = "1024Mi"
        }
        }
    }
  }
}

resource "google_cloud_run_service_iam_binding" "fe_public_access" {
  location = google_cloud_run_v2_service.frontend_app.location
  service  = google_cloud_run_v2_service.frontend_app.name
  role     = "roles/run.invoker"
  members = [
    "allUsers"
  ]
}