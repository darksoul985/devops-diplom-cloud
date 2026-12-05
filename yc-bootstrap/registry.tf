resource "yandex_container_registry" "diplom" {
  name      = "diplom-registry"
  folder_id = var.folder_id

  labels = {
    purpose = "ci-cd"
  }
}

resource "yandex_container_registry_iam_binding" "public_pull" {
  registry_id = yandex_container_registry.diplom.id
  role        = "container-registry.images.puller"
  members     = ["system:allUsers"]
}
