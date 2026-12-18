output "database_name" {
  value={
  for name,db in snowflake_database.database:
    name=>db.name
}
}
