//MYSQL
variable mysql_container_name {
  type        = string
  default     = "mysql-container"
  description = "name this container"
}

variable mysql_root_password{
  type = string
  default = "123456"
  description = "database mysql root password"
}
variable mysql_database{
  type = string
  default = "mysql_db"
  description = "database mysql database"
}

//WORDPRESS
variable wordpress_container_name {
  type        = string
  default = "wordpress-container"
  description = "name this container"
}

variable wordpress_port {
  type        = number
  default = 8080
  description = "porta do wordpress"
}