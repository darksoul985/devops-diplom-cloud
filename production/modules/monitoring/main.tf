resource "kubernetes_namespace_v1" "monitoring" {
  metadata {
    name = "monitoring"
    labels = {
      purpose = "monitoring"
    }
  }
}

resource "helm_release" "kube_monitorint_stack" {
  name = "prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart = "kube-prometheus-stack"
  namespace = kubernetes_namespace_v1.monitoring.metadata[0].name
  version = "~>93.0.0"

  set {
    name = "grafana.adminPassword"
    value = var.grafana_admin_password
  }

  set {
    name = "grafana.service.type"
    value = "NodePort"
  }

  set {
    name = "grafana.service.nodePort"
    value = var.grafana_node_port
  }

  set {
    name = "prometheus.prometheusSpec.serviceMonitorSelectorNilUsesHelmValues"
    value = "false"
  }

  set {
    name = "prometheus.prometheusSpec.podMonitorSelectorNilUsesHelmValues"
    value = "false"
  }

  depends_on = [
    kubernetes_namespace_v1.monitoring
  ]
}
