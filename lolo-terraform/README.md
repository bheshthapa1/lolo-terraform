# Lolo Terraform Project

This project manages the infrastructure for various services on Google Cloud Platform (GCP) using Terraform and Terragrunt.

## Project Structure

- `environment/`: Contains environment-specific configurations managed by Terragrunt.
  - `dev/`: Development environment configuration.
    - `gcloud/`: Contains configurations for GCP services.
      - `cloud-run/`: Configures Cloud Run services.
      - `sql-db/`: Configures SQL databases.
      - `vpc/`: Configures Virtual Private Cloud (VPC) resources.

- `terraform/modules/`: Reusable Terraform modules for GCP services.
  - `cloud-run/`: Cloud Run services.
  - `sql-db/`: SQL DB resources.
  - `vpc/`: Virtual Private Cloud resources.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html)
- [Terragrunt](https://terragrunt.gruntwork.io/)
- Google Cloud SDK configured with appropriate permissions.

## Getting Started

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd lolo-terraform-main/environment/dev/gcloud
   ```

2. **Initialize the project**:
   Run the following command inside the desired environment folder (e.g., `gcloud/`):
   ```bash
   terragrunt init
   ```

3. **Plan your changes**:
   To see what changes will be made without actually applying them:
   ```bash
   terragrunt plan
   ```

4. **Apply the changes**:
   Deploy the infrastructure:
   ```bash
   terragrunt apply
   ```

5. **Destroy the infrastructure**:
   To remove the infrastructure created by Terraform:
   ```bash
   terragrunt destroy
   ```
