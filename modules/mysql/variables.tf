variable mysql_container_name {
  type        = string
  description = "name this container"
}
variable mysql_container_port {
  type = number
  description = "container external port"
}
variable mysql_root_password{
  type = string
  description = "database mysql root password"
}
variable mysql_database{
  type = string
  description = "database mysql database"
}