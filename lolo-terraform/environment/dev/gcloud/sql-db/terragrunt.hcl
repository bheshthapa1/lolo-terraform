# include main environment variables from parent terragrunt file
include {
  path = find_in_parent_folders("environment/terragrunt.hcl")
}

terraform {
  source = "../../../../terraform/modules//sql-db/"
}

dependency "vpc" {
    config_path = "../vpc"
    mock_outputs = {
      network_name = "mock-network-name"
      subnetwork_name="mock-subnetwork-name"
    }
}

inputs = {
    network_name      = "lolo-legacy-network-dev"
    subnetwork_name   = "lolo-legacy-subnetwork-dev"
}


