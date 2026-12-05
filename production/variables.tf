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

variable "vpc_name" {
  type        = string
  default     = "network-vpc"
  description = "The main network for a netology`s diplom"
}

variable "vpc_subnets" {
  type = set(object({
    name = string,
    zone = string,
    cidr = string
  }))
  description = "The set is intended for creating subnets."
  default = [
    {
      name = "subnet-d"
      zone = "ru-central1-d"
      cidr = "10.0.1.0/24"
    },
    {
      name = "subnet-e",
      zone = "ru-central1-e"
      cidr = "10.0.2.0/24"
    },
    {
      name = "subnet-a",
      zone = "ru-central1-a"
      cidr = "10.0.3.0/24"
    }
  ]
}

variable "bastion_subnet" {
  type = object({
    name = string,
    zone = string,
    cidr = string
  })
  description = "Subnet for bastion host (without NAT route table)"
  default = {
    name = "subnet-a-bastion",
    zone = "ru-central1-a",
    cidr = "10.0.4.0/24"
  }
}

variable "environment" {
  type    = string
  default = "production"
}

variable "managedby" {
  type    = string
  default = "terraform"
}

variable "cluster_name" {
  type        = string
  default     = "k8s-cluster"
  description = "The name of the Kubernetes cluster."
}

variable "vm_specifications" {
  description = "Balancer specifications"
  type = map(object({
    platform      = string,
    host_name     = string,
    cores         = number,
    memory        = number,
    core_fraction = number,
    hdd_size      = number,
    hdd_type      = string,
    preemptible   = bool,
  }))
  default = {
    bastion = {
      platform      = "standard-v3",
      host_name     = "bastion"
      cores         = 2,
      memory        = 2,
      core_fraction = 50,
      hdd_size      = 10,
      hdd_type      = "network-hdd",
      preemptible   = true
    },
    compute = {
      platform      = "standard-v3",
      host_name     = "master"
      cores         = 2,
      memory        = 2,
      core_fraction = 50,
      hdd_size      = 10,
      hdd_type      = "network-hdd",
      preemptible   = true
    },
    worker = {
      platform      = "standard-v3",
      host_name     = "worker"
      cores         = 2,
      memory        = 2,
      core_fraction = 20,
      hdd_size      = 10,
      hdd_type      = "network-hdd",
      preemptible   = true
    },
    gitlab = {
      platform      = "standard-v3",
      host_name     = "yc-gitlab"
      cores         = 4,
      memory        = 8,
      core_fraction = 50,
      hdd_size      = 20,
      hdd_type      = "network-hdd",
      preemptible   = false
    }
  }
}

variable "web_os_image" {
  type        = string
  default     = "ubuntu-2404-lts"
  description = "OS image"
}

variable "username" {
  type        = string
  default     = "ubuntu"
  description = "SSH user"
}

variable "k8s_master_zones" {
  type        = set(string)
  description = "Kubernetes: the number of master machines in the cluster"
  default     = ["ru-central1-a"]
}

variable "worker_count_by_zone" {
  type        = map(number)
  description = "Зона → сколько ВМ создавать"
  default = {
    "ru-central1-d" = 1,
    "ru-central1-e" = 1
  }
}

variable "grafana_admin_password" {
  type        = string
  description = "Passworde for the Grafana admin user"
  sensitive   = true
}

variable "grafana_node_port" {
  description = "NotePort for Grafana service"
  type        = number
  default     = 32050
}

variable "runner_token" {
  type = string
  description = "Gitlab Runner registration token"
  sensitive = true
}
