terraform {
  required_version = "~>1.15.2"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">=0.90.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~>2.30"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~>2.15"
    }
  }
  backend "s3" {
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    bucket = "tfstate-bucket-sol"
    region = "ru-central1"
    key    = "terraform/diplom.tfstate"

    use_lockfile   = true
    use_path_style = true

    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true

    shared_credentials_files = ["~/.aws/credentials"]
  }
}

provider "yandex" {
  zone                      = var.default_zone
  cloud_id                  = var.cloud_id
  folder_id                 = var.folder_id
  service_account_key_file  = pathexpand("~/.yc/sa-key.json")
}

provider "kubernetes" {
  config_path = "~/.kube/netologi_diplom/admin.conf"
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/netologi_diplom/admin.conf"
  }
}
