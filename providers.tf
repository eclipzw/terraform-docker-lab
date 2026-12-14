terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

variable "docker_host" {
  type    = string
  default = "npipe:////./pipe/dockerDesktopLinuxEngine"
}

provider "docker" {
  host = var.docker_host
}
