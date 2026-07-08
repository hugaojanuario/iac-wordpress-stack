terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

//docker volume
resource "docker_volume" "mysql_data"{
  name = "mysql_database_data"
}

resource "docker_image" "mysql" {
  name = "mysql:latest"
  keep_locally = true
}

resource "docker_container" "mysql" {
  image = docker_image.mysql.image_id
  name  = var.mysql_container_name

  env = [
    "MYSQL_ROOT_PASSWORD=${var.mysql_root_password}",
    "MYSQL_DATABASE=${var.mysql_database}"
  ]

  mounts {
    target = "/var/lib/mysql"
    source = docker_volume.mysql_data.name
    type   = "volume"
  }

  networks_advanced {                                                                                                                                                               
    name = var.network_name
  }


}
