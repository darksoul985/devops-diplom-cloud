resource "yandex_lb_target_group" "balancer_group" {
  name = "${var.cluster_name}-target-group"
  region_id = "ru-central1"

  dynamic "target" {
    for_each = range(length(var.worker_privat_ips))
    content {
      address = var.worker_privat_ips[target.key]
      subnet_id = var.worker_subnet_ids[target.key]
    }
  }

  labels = {
    managed_by = var.managedby
  }
}

resource "yandex_lb_network_load_balancer" "lb_app" {
  name = "${var.cluster_name}-app-lb"

  listener {
    name = "app-listener"
    port = var.app_ports
    target_port = var.app_target_ports
    external_address_spec {
      ip_version = "ipv4"
    }
  }
  
  attached_target_group {
    target_group_id = yandex_lb_target_group.balancer_group.id
    healthcheck {
      name = "http-healthcheck"
      http_options {
        port = var.app_healthcheck_ports
        path = "/health"
      }
    }
  }

  lifecycle {
    prevent_destroy = false
  }
}

resource "yandex_lb_network_load_balancer" "lb_grafana" {
  name = "${var.cluster_name}-grafana-lb"

  depends_on = [yandex_lb_network_load_balancer.lb_app]

  listener {
    name = "grafana-listener"
    port = var.grafana_port
    target_port = var.grafana_target_port
    external_address_spec {
      ip_version = "ipv4"
    }
  }

  attached_target_group {
    target_group_id = yandex_lb_target_group.balancer_group.id
    healthcheck {
      name = "tcp-healthcheck"
      tcp_options {
        port = var.grafana_healthcheck_port
      }
    }
  }

  labels = {
    managed_by = var.managedby
    purpose = "monitoring"
  }
  
  lifecycle {
    prevent_destroy = false
  }
}
