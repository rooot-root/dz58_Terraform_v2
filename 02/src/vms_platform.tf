# --- Подсеть для второй ВМ ---
resource "yandex_vpc_subnet" "develop_b" {
  name           = "develop-b"
  zone           = local.zone_db
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["172.16.0.0/24"]
}

data "yandex_compute_image" "web" {
  family = "ubuntu-2004-lts"
}

resource "yandex_compute_instance" "web" {
  name        = local.vm_web_name
  platform_id = local.platform_id_web
  zone        = local.zone_web

  resources {
    core_fraction = var.vms_resources["web"].core_fraction
    cores         = var.vms_resources["web"].cores
    memory        = var.vms_resources["web"].memory
  }

  boot_disk {
    initialize_params {
      image_id    = data.yandex_compute_image.web.image_id
      type        = var.vms_resources["web"].hdd_type
      size        = var.vms_resources["web"].hdd_size
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources["web"].preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  metadata = var.vms_metadata
}

data "yandex_compute_image" "db" {
  family = "ubuntu-2004-lts"
}

resource "yandex_compute_instance" "db" {
  name        = local.vm_db_name
  zone        = local.zone_db
  platform_id = local.platform_id_db

  resources {
    core_fraction = var.vms_resources["db"].core_fraction
    cores         = var.vms_resources["db"].cores
    memory        = var.vms_resources["db"].memory
  }

  boot_disk {
    initialize_params {
      image_id    = data.yandex_compute_image.db.image_id
      type        = var.vms_resources["db"].hdd_type
      size        = var.vms_resources["db"].hdd_size
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources["db"].preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop_b.id
    nat       = true
  }

  metadata = var.vms_metadata
}
