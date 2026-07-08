terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

module "mysql" {
  source = "./modules/mysql"

  mysql_container_name = var.mysql_container_name
  mysql_root_password = var.mysql_root_password
  mysql_database = var.mysql_database
  network_name = docker_network.private_network.name

  providers = {
  docker = docker
}

}

provider "docker" {
  # Configuration options
}

resource "docker_network" "private_network" {
  name = "iac_wordpress_network"
}