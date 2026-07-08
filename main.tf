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

module "wordpress" {
  source = "./modules/wordpress"

  wordpress_container_name = var.wordpress_container_name
  wordpress_port = var.wordpress_port
  network_name = docker_network.private_network.name
  db_host = module.mysql.db_host
  db_name = module.mysql.db_name
  db_user = module.mysql.db_user
  db_password = module.mysql.db_password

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