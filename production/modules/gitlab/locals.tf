locals {
  subnets_by_zone  = { for k, v in var.subnet_ids : v[0] => v[1]... }
  k8s_master_zones = tolist(var.k8s_master_zones)

  metadata_gitlab = {
    user-data = templatefile("${path.module}/templates/cloud-init.tpl", {
      username               = "${var.username}"
      # hostname               = "${var.gitlab_specifications.host_name}"
      ssh_public_key_content = file(var.ssh_public_key)
    })
  }
}
