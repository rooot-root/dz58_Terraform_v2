terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  cloud_id            = var.cloud_id
  folder_id           = var.folder_id
  zone                = var.default_zone
  service_account_key_file = var.service_account_key_file
}

resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}

resource "yandex_vpc_subnet" "develop" {
  name           = "develop-vpc"
  zone           = var.default_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2004-lts"
}

output "vpc" {
  value = {
    id   = yandex_vpc_network.develop.id
    name = yandex_vpc_network.develop.name
  }
}

output "subnets" {
  value = {
    develop = {
      id          = yandex_vpc_subnet.develop.id
      name        = yandex_vpc_subnet.develop.name
      cidr        = yandex_vpc_subnet.develop.v4_cidr_blocks
      zone        = yandex_vpc_subnet.develop.zone
    }
    develop_b = {
      id          = yandex_vpc_subnet.develop_b.id
      name        = yandex_vpc_subnet.develop_b.name
      cidr        = yandex_vpc_subnet.develop_b.v4_cidr_blocks
      zone        = yandex_vpc_subnet.develop_b.zone
    }
  }
}
