terraform {
  required_version = "~>1.15.2"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">=0.90.0"
    }
  }
}

provider "yandex" {
  zone      = var.default_zone
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
}
