resource "docker_image" "nginx" {
  name         = "nginx:stable-alpine"
  keep_locally = true
}

resource "docker_network" "lab" {
  name   = "terraform-lab-network"
  driver = "bridge"
}

resource "docker_container" "web" {
  for_each = toset(["web1", "web2"])

  name  = "terraform-lab-${each.key}"
  image = docker_image.nginx.image_id

  networks_advanced {
    name    = docker_network.lab.name
    aliases = [each.key]
  }

  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = "Reponse du serveur ${each.key}"
  }
}

resource "docker_container" "proxy" {
  name  = "terraform-lab-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab.name
  }

  ports {
    internal = 80
    external = 8090
    ip       = "127.0.0.1"
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = file("${path.module}/nginx.conf")
  }

  depends_on = [docker_container.web]
}
