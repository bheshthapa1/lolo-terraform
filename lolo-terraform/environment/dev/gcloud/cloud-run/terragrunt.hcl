# include main environment variables from parent terragrunt file
include {
  path = find_in_parent_folders("environment/terragrunt.hcl")
}

terraform {
  source = "../../../../terraform/modules//cloud-run/"
}

dependency "vpc" {
    config_path = "../vpc"
    mock_outputs = {
      network_name="mock-network-name"
      subnetwork_name="mock-subnetwork-name"
    }
}

dependency "sql_db" {
    config_path = "../sql-db"
    mock_outputs = {
      db_private_ip_address = "mock-db-private-ip-address"
      database_name="mock-db-name"
      database_user="mock-db-user"
      database_password="mock-db-password"
    }
}

inputs = {
    network_name=dependency.vpc.outputs.network_name
    subnetwork_name=dependency.vpc.outputs.subnetwork_name
    db_private_ip_address=dependency.sql_db.outputs.db_private_ip_address
    database_name=dependency.sql_db.outputs.database_name
    database_user=dependency.sql_db.outputs.database_user
    database_password=dependency.sql_db.outputs.database_password
}
