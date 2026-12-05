data "yandex_compute_image" "ubuntu" {
  family = var.web_os_image
}

resource "yandex_compute_instance" "bastion" {
  name        = "${var.cluster_name}-bastion"
  zone        = var.zone
  platform_id = var.vm_specifications.bastion.platform
  hostname    = var.vm_specifications.bastion.host_name

  resources {
    cores         = var.vm_specifications.bastion.cores
    memory        = var.vm_specifications.bastion.memory
    core_fraction = var.vm_specifications.bastion.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vm_specifications.bastion.hdd_size
      type     = var.vm_specifications.bastion.hdd_type
    }
    auto_delete = true
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  metadata = {
    user-data = templatefile("${path.module}/templates/cloud-init.tpl", {
      username               = "${var.username}"
      ssh_public_key_content = file(var.ssh_public_key)
      hostname               = "${var.vm_specifications.bastion.host_name}"
    })
  }

  labels = {
    cluster     = var.cluster_name
    role        = var.vm_specifications.bastion.host_name
    managed_by  = var.managedby
    environment = var.environment
  }

  scheduling_policy {
    preemptible = var.vm_specifications.bastion.preemptible

  }
}
