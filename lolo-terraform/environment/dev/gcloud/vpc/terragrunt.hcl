# include main environment variables from parent terragrunt file
include {
  path = find_in_parent_folders("environment/terragrunt.hcl")
}

terraform {
  source = "../../../../terraform/modules//vpc/"
}

