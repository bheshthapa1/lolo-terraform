locals {
  inputs        = read_terragrunt_config("inputs.hcl").inputs
  google_inputs = read_terragrunt_config(find_in_parent_folders("dev/gcloud/inputs.hcl")).inputs


  dir_parsed = regex(".*/environment/(?P<env>.*?)/(?P<module>.*?)$", get_terragrunt_dir())
  env        = local.dir_parsed.env
  module     = local.dir_parsed.module

  #keys_dir           = "${abspath(path_relative_from_include())}/../keys"
  keys_dir           = dirname(find_in_parent_folders("keys/${local.google_inputs.CREDENTIALS_FILE}")) # Adjust the file to one that exists in keys directory
  google_credentials = "${local.keys_dir}/${local.google_inputs.CREDENTIALS_FILE}"
}

remote_state {
  backend = "gcs"

  config = {
    bucket      = local.google_inputs.STATE_BUCKET
    credentials = local.google_credentials
    prefix      = "${path_relative_to_include()}/terraform.tfstate"
    location    = local.google_inputs.REGION
    project     = local.google_inputs.project_id
  }

  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "google-beta" {
  credentials = file("${local.google_credentials}")
  project     = "${local.google_inputs.project_id}"
  region      = "${local.google_inputs.REGION}"
}

provider "google" {
  credentials = file("${local.google_credentials}")
  project     = "${local.google_inputs.project_id}"
  region      = "${local.google_inputs.REGION}"
}
EOF
}

inputs = merge(
  local.inputs,
  local.google_inputs,
  {
    KEYS_DIR = local.keys_dir
  }
)
