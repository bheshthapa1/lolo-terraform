inputs = {
  fe_service_name       = "terraform-fe-service"
  be_service_name="terraform-be-service"
  region             = "us-east1"
  fe_image            = "us-east1-docker.pkg.dev/rich-torus-428117-m8/lolo-frontend-dev/lolo-frontend@sha256:6e69920e2cf030e8b3b9f848cd62ccb1d9ef5a9f8cf6868606e12c292f82e572"
  be_image = "us-east1-docker.pkg.dev/rich-torus-428117-m8/lolo-backend-nestjs/lolo-backend-nestjs@sha256:c390a757fe26ea3a1a099f174b7e24f7741e63d4eeda77617e08d0303fbccdb3"
  service_account_id = "cloud-run-sa"
  database_password   = "QVb?3Q89g2g>"
}
