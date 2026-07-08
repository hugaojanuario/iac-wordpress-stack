variable wordpress_container_name {
  type        = string
  description = "name this container"
}

variable wordpress_port {
  type        = number
  description = "porta do wordpress"
}

variable "network_name" {
  type = string
  description = "Docker network onde anexar o container"
}

variable "db_host" {
  type        = string
  description = "Hostname do MySQL (nome do container mysql)"
}

variable "db_name" {
  type        = string
  description = "Nome do database MySQL"
}

variable "db_user" {
  type        = string
  description = "Usuário do MySQL"
}

variable "db_password" {
  type        = string
  description = "Senha do MySQL"
  sensitive   = true
}
  

