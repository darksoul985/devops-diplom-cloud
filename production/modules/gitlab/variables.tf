variable "subnet_ids" {
  type        = map(list(string))
  description = "Network VPC as {key: value}"
}

variable "managedby" {
  description = "Managed env name"
  type    = string
}

variable "cluster_name" {
  description = "K8s claster name"
  type = string
}

variable "default_zone" {
  type        = string
  description = "Default zone for Gitlab"
}

variable "gitlab_specifications" {
  description = "Balancer specifications"
  type = object({
    platform      = string,
    host_name     = string,
    cores         = number,
    memory        = number,
    core_fraction = number,
    hdd_size      = number,
    hdd_type      = string,
    preemptible   = bool,
  })
}

variable "username" {
  type        = string
  description = "SSH user"
}

variable "ssh_public_key" {
  type        = string
  description = "Path to ssh public key"
}

variable "k8s_master_zones" {
  type        = set(string)
  description = "Kubernetes: the number of master machines in the cluster"
}
