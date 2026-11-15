// создаем сервисный аккаунт
resource "yandex_iam_service_account" "terraform-sa" {
  name        = var.sa
  description = "сервисный аккаунт для использования при выполнении диплоной работы"
  folder_id   = var.folder_id
}

// назначение ролей сервисному аккаунту (редактор облака, админ бакета, чтение secrets)
resource "yandex_resourcemanager_folder_iam_member" "sa_roles" {
  for_each = toset([
    "editor",
    "storage.admin",
    "vpc.admin",
    "compute.admin",
    "container-registry.admin",
    "load-balancer.admin"
  ])

  folder_id = var.folder_id
  role      = each.value
  member    = "serviceAccount:${yandex_iam_service_account.terraform-sa.id}"

  depends_on = [yandex_iam_service_account.terraform-sa]
}
