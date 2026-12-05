variable "managedby" {
  description = "Managed env name"
  type    = string
}
variable "cluster_name" {
  description = "K8s claster name"
  type = string
}

variable "worker_privat_ips" {
  description = "Privat IPs of worker nodes"
  type = list(string)
}

variable "worker_subnet_ids" {
  description = "Subnets ID for each worker node"
  type = list(string)
}

variable "app_ports" {
  description = "External ports for web applications"
  type = number
  default = 80
}

variable "app_target_ports" {
  description = "Internal target port for web application"
  type = number
  default = 32051
}

variable "app_healthcheck_ports" {
  description = "Ports for healthcheck of web app"
  type = number
  default = 32051
}

variable "grafana_port" {
  description = "External port for Grafana"
  type = number
  default = 3000
}

variable "grafana_target_port" {
  description = "Internal target port for Grafana"
  type = number
  default = 32050
}

variable "grafana_healthcheck_port" {
  description = "Ports for healthcheck of Grafana"
  type = number
  default = 32050
}
