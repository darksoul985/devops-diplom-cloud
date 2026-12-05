output "web_app_balancer_ip" {
  description = "External IP of web application load balancer"
  value = one([
    for listener in yandex_lb_network_load_balancer.lb_app.listener :
    one(listener.external_address_spec).address
  ])
}


output "grafana_balancer_ip" {
  description = "External IP of grafana load balancer"
  value = one([
    for listener in yandex_lb_network_load_balancer.lb_grafana.listener :
    one(listener.external_address_spec).address
  ])
}
