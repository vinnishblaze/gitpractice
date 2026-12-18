
terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 2.21"
    }
  }
}

provider "snowflake" {
  organization_name = var.organization_name
  account_name      = var.account_name
  user              = var.user_name

  authenticator          = "SNOWFLAKE_JWT"
  private_key            = file(var.private_key_path)
  private_key_passphrase = var.private_key_passphrase
  role                   = var.role_name
}
