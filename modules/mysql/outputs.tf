output "container_ip" {
  value       = docker_container.mysql.network_data[0].ip_address
  description = "O endereço IP do contêiner em execução"
}

output "container_id" {
  value       = docker_container.mysql.id
  description = "O ID único do contêiner"
}

output "image_id" {
  value       = docker_container.mysql.image
  description = "O ID da imagem do contêiner"
}

output "db_host" {
  value = var.mysql_container_name
  description = "Hostname do MySQL do docker network"
}

output "db_name" {
  value = var.mysql_database
  description = "Nome do Banco MySQL"
}

output "db_user" {
  value = "root"
  description = "Usuario do MySQL"
}

output "db_password" {
  value = var.mysql_root_password
  description = "Senha do MySQL"
  sensitive = true
}