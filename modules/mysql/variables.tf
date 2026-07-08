variable mysql_container_name {
  type        = string
  description = "name this container"
}
variable mysql_root_password{
  type = string
  description = "database mysql root password"
}
variable mysql_database{
  type = string
  description = "database mysql database"
}
variable "network_name" {
    type        = string                                                                                                                                                              
    description = "docker network to attach"                                                                                                                                        
  }