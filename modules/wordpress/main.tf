terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_volume" "wordpress_data"{
  name = "wordpress_data"
}

resource "docker_image" "wordpress" {
  name = "wordpress:latest"
  keep_locally = true
}

resource "docker_container" "wordpress" {
  image = docker_image.wordpress.image_id
  name  = var.wordpress_container_name

  env = [
    "WORDPRESS_DB_HOST=${var.db_host}:3306",
    "WORDPRESS_DB_PASSWORD=${var.db_password}",
    "WORDPRESS_DB_NAME=${var.db_name}",
    "WORDPRESS_DB_USER=${var.db_user}",
  ]


  mounts {
    target = "/var/www/html"
    source = docker_volume.wordpress_data.name
    type   = "volume"
  }

  networks_advanced {                                                                                                                                                               
    name = var.network_name
  }

  ports {
    internal = 80
    external = var.wordpress_port
  }

}
