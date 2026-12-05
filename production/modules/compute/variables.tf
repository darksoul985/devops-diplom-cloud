variable "subnet_ids" {
  type        = map(list(string))
  description = "Network VPC as {key: value}"
}

variable "k8s_master_zones" {
  type        = set(string)
  description = "Kubernetes: the number of master machines in the cluster"
}

variable "cluster_name" {
  type        = string
  description = "The name of the Kubernetes cluster."
}

variable "vm_specifications" {
  description = "Compute specifications"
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
}

variable "web_os_image" {
  type        = string
  description = "OS image"
}

variable "environment" {
  type = string
}

variable "managedby" {
  type = string
}

variable "username" {
  type        = string
  description = "SSH user"
}

variable "worker_count_by_zone" {
  type        = map(number)
  description = "Зона → сколько ВМ создавать"
}

variable "ssh_public_key" {
  type        = string
  description = "Path to ssh public key"
}
