output "grafana_url" {
  description = "Grafana URL"
  value = "http://<worker-public-ip>:${var.grafana_node_port}"
}
