variable "cloud_id" {
  type    = string
  description = "ID облака (https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id)"
  sensitive = true
}

variable "folder_id" {
  type    = string
  description = "ID папки (https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id)"
  sensitive = true
}

variable "vpc_name" {
  type    = string
  default = "develop-vpc"
  description = "Имя VPC"
}

variable "vms_ssh_public_root_key" {
  type    = string
  description = "Открытая часть SSH-ключа (формат: ubuntu:<ключ>)"
  sensitive = true
}

variable "service_account_key_file" {
  type    = string
  description = "Путь к файлу с авторизованным ключом сервисного аккаунта (JSON)"
  sensitive = true
}

variable "default_zone" {
  type    = string
  default = "ru-central1-a"
  description = "Зона по умолчанию"
}

variable "default_cidr" {
  type    = list(string)
  default = ["10.0.0.0/16"]
  description = "CIDR для подсети"
}

variable "vms_resources" {
  type = map(object({
    cores        = number
    memory       = number
    core_fraction = number
    hdd_size     = number
    hdd_type     = string
    preemptible  = bool
  }))
  description = "Ресурсы ВМ: web, db"
}

variable "vms_metadata" {
  type    = map(string)
  description = "Общие метаданные для всех ВМ"
}