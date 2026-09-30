resource "snowflake_schema" "schema" {
  name = "practice"
  database = snowflake_database.database.name
  comment = "this is a practice schema"
}
