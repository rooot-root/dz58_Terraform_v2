variable "cloud_id" {
  type        = string
  description = "ID облака (https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id)"
  sensitive   = true
}

variable "folder_id" {
  type        = string
  description = "ID папки (https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id)"
  sensitive   = true
}

variable "vpc_name" {
  type        = string
  default     = "develop-vpc"
  description = "Имя VPC"
}

variable "vms_ssh_public_root_key" {
  type        = string
  description = "Открытая часть SSH-ключа (формат: ubuntu:<ключ>)"
  sensitive   = true
}

variable "service_account_key_file" {
  type        = string
  description = "Путь к файлу с авторизованным ключом сервисного аккаунта (JSON)"
  sensitive   = true
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "Зона по умолчанию"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.0.0/16"]
  description = "CIDR для подсети"
}

# --- Переменные для ВМ web (префикс vm_web_) ---

variable "vm_web_name_prefix" {
  type        = string
  default     = "netology"
  description = "Префикс имени ВМ web"
}

variable "vm_web_name_env" {
  type        = string
  default     = "develop"
  description = "Окружение в имени ВМ web"
}

variable "vm_web_name_suffix" {
  type        = string
  default     = "platform-web"
  description = "Суффикс имени ВМ web"
}

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Платформа ВМ web"
}

variable "vm_web_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "Зона ВМ web"
}

# --- Переменные для ВМ db (префикс vm_db_) ---

variable "vm_db_name_prefix" {
  type        = string
  default     = "netology"
  description = "Префикс имени ВМ db"
}

variable "vm_db_name_env" {
  type        = string
  default     = "develop"
  description = "Окружение в имени ВМ db"
}

variable "vm_db_name_suffix" {
  type        = string
  default     = "platform-db"
  description = "Суффикс имени ВМ db"
}

variable "vm_db_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Платформа ВМ db"
}

variable "vm_db_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "Зона ВМ db (ru-central1-b недоступна, используем ru-central1-d)"
}

# --- Ресурсы ВМ (единая map(object) для обеих ВМ) ---

variable "vms_resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    hdd_type      = string
    preemptible   = bool
  }))
  description = "Ресурсы ВМ: web, db"
}

# --- Метаданные ВМ (единая map, общая для всех ВМ) ---

variable "vms_metadata" {
  type        = map(string)
  description = "Общие метаданные для всех ВМ"
}

# --- Неиспользуемые переменные (закомментированы по заданию 6) ---
# variable "vm_web_cores" { ... }
# variable "vm_web_memory" { ... }
# variable "vm_web_core_fraction" { ... }