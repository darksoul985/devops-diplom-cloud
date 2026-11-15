# cloud
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "Объявляем дефолтную зону сети"
}

# sa name
variable "sa" {
  type        = string
  default     = "sa-diplom"
  description = "сервисный аккаунт для управления стейтом"
}

# bucket name
variable "bucket" {
  type    = string
  default = "tfstate-bucket-sol"
}
