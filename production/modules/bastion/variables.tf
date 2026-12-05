variable "cluster_name" {
  type        = string
  description = "The name of the Kubernetes cluster."
}

variable "zone" {
  type        = string
  description = "Avalible zone."
}

variable "vm_specifications" {
  description = "Bastion specifications"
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

variable "subnet_id" {
  type        = string
  description = "The subnet ID where the bastion will be created."
}

variable "username" {
  type        = string
  description = "SSH user"
}

variable "ssh_public_key" {
  type        = string
  description = "Path to SSH public key"
}

variable "environment" {
  type        = string
  description = "The prodation enviromant name"
}

variable "managedby" {
  type        = string
  description = "The prodation manager name"
}
