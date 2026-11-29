variable "vpc_name" {
  type        = string
  description = "The main network for a netology`s diplom"
}

variable "vpc_subnets" {
  type = set(object({
    name = string,
    zone = string,
    cidr = string
  }))
  description = "The set is intended for creating subnets."
}

variable "environment" {
  type        = string
  description = "The prodation enviromant name"
}

variable "managedby" {
  type        = string
  description = "The prodation manager name"
}

variable "cluster_name" {
  type        = string
  description = "The name of the Kubernetes cluster."
}
