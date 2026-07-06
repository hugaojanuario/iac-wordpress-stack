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