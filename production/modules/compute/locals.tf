locals {
  subnets_by_zone  = { for k, v in var.subnet_ids : v[0] => v[1]... }
  k8s_master_zones = tolist(var.k8s_master_zones)
  worker_list = flatten([
    for zone, count in var.worker_count_by_zone : [
      for i in range(count) : {
        name      = "${var.cluster_name}-worker-${zone}-${i + 1}"
        zone      = zone
        subnet_id = local.subnets_by_zone[zone][i % length(local.subnets_by_zone[zone])]
        index     = i + 1
      }
    ]
  ])

  wms = { for vm in local.worker_list : vm.name => vm }

  metadata_master = {
    user-data = templatefile("${path.module}/templates/cloud-init.tpl", {
      username               = "${var.username}"
      hostname               = "${var.vm_specifications.compute.host_name}"
      ssh_public_key_content = file(var.ssh_public_key)
    })
  }
  metadata_worker = {
    user-data = templatefile("${path.module}/templates/cloud-init.tpl", {
      username               = "${var.username}"
      hostname               = "${var.vm_specifications.worker.host_name}"
      ssh_public_key_content = file(var.ssh_public_key)
    })
  }
}
