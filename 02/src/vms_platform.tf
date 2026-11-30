# --- Подсеть для второй ВМ ---
resource "yandex_vpc_subnet" "develop_b" {
  name           = "develop-b"
  zone           = var.vm_db_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["172.16.0.0/24"]
}

# --- Группа безопасности для SSH ---
resource "yandex_vpc_security_group" "ssh" {
  name       = "ssh-allow"
  network_id = yandex_vpc_network.develop.id

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 22
  }

  egress {
    protocol       = "ANY"
    description    = "All outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

data "yandex_compute_image" "web" {
  family = "ubuntu-2004-lts"
}

resource "yandex_compute_instance" "web" {
  name                      = local.vm_web_name
  platform_id               = var.vm_web_platform_id
  zone                      = var.vm_web_zone
  allow_stopping_for_update = true

  resources {
    core_fraction = var.vms_resources["web"].core_fraction
    cores         = var.vms_resources["web"].cores
    memory        = var.vms_resources["web"].memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.web.image_id
      type     = var.vms_resources["web"].hdd_type
      size     = var.vms_resources["web"].hdd_size
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources["web"].preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.ssh.id]
  }

  metadata = var.vms_metadata
}

data "yandex_compute_image" "db" {
  family = "ubuntu-2004-lts"
}

resource "yandex_compute_instance" "db" {
  name                      = local.vm_db_name
  zone                      = var.vm_db_zone
  platform_id               = var.vm_db_platform_id
  allow_stopping_for_update = true

  resources {
    core_fraction = var.vms_resources["db"].core_fraction
    cores         = var.vms_resources["db"].cores
    memory        = var.vms_resources["db"].memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.db.image_id
      type     = var.vms_resources["db"].hdd_type
      size     = var.vms_resources["db"].hdd_size
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources["db"].preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_b.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.ssh.id]
  }

  metadata = var.vms_metadata
}