data "yandex_compute_image" "ubuntu" {
  family = var.web_os_image
}

resource "yandex_compute_instance" "master" {
  count = length(local.k8s_master_zones)

  name        = "${var.cluster_name}-master-${count.index + 1}"
  zone        = local.k8s_master_zones[count.index]
  platform_id = var.vm_specifications.compute.platform

  resources {
    cores         = var.vm_specifications.compute.cores
    memory        = var.vm_specifications.compute.memory
    core_fraction = var.vm_specifications.compute.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vm_specifications.compute.hdd_size
      type     = var.vm_specifications.compute.hdd_type
    }
    auto_delete = true
  }

  network_interface {
    subnet_id = local.subnets_by_zone[local.k8s_master_zones[count.index]][0]
    nat       = false
  }

  scheduling_policy {
    preemptible = var.vm_specifications.compute.preemptible
  }

  metadata = local.metadata_master


  labels = {
    cluster     = var.cluster_name
    role        = "master"
    managed_by  = var.managedby
    environment = var.environment
  }
}


resource "yandex_compute_instance" "worker" {
  for_each = local.wms

  name        = each.key
  zone        = each.value.zone
  platform_id = var.vm_specifications.compute.platform

  resources {
    cores         = var.vm_specifications.worker.cores
    memory        = var.vm_specifications.worker.memory
    core_fraction = var.vm_specifications.worker.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vm_specifications.worker.hdd_size
      type     = var.vm_specifications.worker.hdd_type
    }
    auto_delete = true
  }

  network_interface {
    subnet_id = each.value.subnet_id
    nat       = false
  }

  scheduling_policy {
    preemptible = var.vm_specifications.worker.preemptible
  }

  metadata = local.metadata_worker

  labels = {
    cluster     = var.cluster_name
    role        = "worker"
    managed_by  = var.managedby
    environment = var.environment
  }
}
