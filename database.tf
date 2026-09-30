resource "snowflake_database" "database" {
  name = "practice_tf"
  comment = "this is a practice database"
  }

resource "snowflake_grant_privileges_to_account_role" "example" {
  privileges        = ["usage"]
  account_role_name = "tf_provisioner"
  on_account_object {
    object_type = "DATABASE"
    object_name = snowflake_database.database.name
  }
}