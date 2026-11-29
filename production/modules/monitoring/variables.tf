variable "grafana_admin_password" {
  type = string
  description = "Passworde for the Grafana admin user"
  sensitive = true
}

variable "grafana_node_port" {
  description = "NotePort for Grafana service"
  type = number
  default = 32050
}
