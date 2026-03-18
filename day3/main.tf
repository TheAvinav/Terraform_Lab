terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {
  # This connects to the Docker engine via the WSL-to-Windows socket
  host = "unix:///var/run/docker.sock"
}

# 1. Pull the Nginx Image
resource "docker_image" "nginx_img" {
  name         = "nginx:latest"
  keep_locally = false
}

# 2. Create and Start the Container
resource "docker_container" "nginx_con" {
  # We use image_id here to match the 3.0.1 provider version
  image = docker_image.nginx_img.image_id
  name  = "assignment3-server"
  ports {
    internal = 80
    external = 8080
  }
}

# 3. Output the URL for easy access
output "url" {
  value = "http://localhost:8080"
}
