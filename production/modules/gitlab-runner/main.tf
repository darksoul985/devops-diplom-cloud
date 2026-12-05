resource "kubernetes_namespace" "runner" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_secret" "runner_secret" {
  metadata {
    name = "runner-secret"
    namespace = kubernetes_namespace.runner.metadata[0].name
  }

  data = {
    runner-registration-token = var.runner_token
    # runner_token = ""
  }

  type = "Opaque"
}

resource "helm_release" "gitlab-runner" {
  name = "gitlab-runner"
  repository = "https://charts.gitlab.io"
  chart = "gitlab-runner"
  namespace = kubernetes_namespace.runner.metadata[0].name
  version = "0.60.0"

  force_update = true
  cleanup_on_fail = true

  values = [
    templatefile(
      "${path.module}/templates/config.tpl",{ 
      gitlab_url = var.gitlab_url,
      runner_token = var.runner_token,
      namespace = var.namespace,
      image_tag = var.image_tag,
      tags = var.tags
    })
  ]

  depends_on = [
    kubernetes_namespace.runner,
    kubernetes_secret.runner_secret
  ]
}
