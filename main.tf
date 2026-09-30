terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
      version = "2.21.0"
    }
  }
}

provider "snowflake" {
  user = "tf_svc_user"
  role = "tf_provisioner"
  account_name  = "MRC54721"
  organization_name = "ELYQGAQ"
  authenticator = "SNOWFLAKE_JWT"
  private_key = file("snowflake_private_key.pem")
  private_key_passphrase ="1234"
}
