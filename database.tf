resource "snowflake_database" "database" {
  for_each = toset(var.database_name)
  name     = each.value
}