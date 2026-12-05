data "yandex_compute_image" "gitlab" {
  name      = "gitlab-v20260916"
  folder_id = "standard-images"
}

resource "yandex_compute_instance" "gitlab" {
  name      = "gitlab"
  zone      = local.k8s_master_zones[0]
  hostname = var.gitlab_specifications.host_name
  platform_id = var.gitlab_specifications.platform

  resources {
    cores  = var.gitlab_specifications.cores
    memory = var.gitlab_specifications.memory
    core_fraction = var.gitlab_specifications.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.gitlab.id
      size     = max(var.gitlab_specifications.hdd_size, data.yandex_compute_image.gitlab.min_disk_size)
      type     = var.gitlab_specifications.hdd_type
      name = "${var.gitlab_specifications.host_name}-disk"
    }
    auto_delete = true
  }

  network_interface {
    subnet_id = local.subnets_by_zone[local.k8s_master_zones[0]][0]
    nat       = true
  }

  metadata = local.metadata_gitlab

  labels = {
    managed_by = var.managedby
    purpose = "cicd"
  }

  scheduling_policy {
    preemptible = var.gitlab_specifications.preemptible
  }
  
  # TODO поменять в финальной версии
  lifecycle {
    prevent_destroy = false
  }
}
