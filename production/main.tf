module "vpc" {
  source       = "./modules/vpc"
  vpc_name     = var.vpc_name
  vpc_subnets  = var.vpc_subnets
  environment  = var.environment
  managedby    = var.managedby
  cluster_name = var.cluster_name
}

module "bastion" {
  source = "./modules/bastion"

  zone              = "ru-central1-a"
  vm_specifications = var.vm_specifications
  web_os_image      = var.web_os_image
  subnet_id         = [for net, val in module.vpc.vpc_subnet_id : val if net == "subnet-a"][0][1]
  username          = var.username
  ssh_public_key    = local.ssh_public_key
  environment       = var.environment
  managedby         = var.managedby
  cluster_name      = var.cluster_name
}

module "compute" {
  source               = "./modules/compute"
  subnet_ids           = module.vpc.vpc_subnet_id
  k8s_master_zones     = var.k8s_master_zones
  vm_specifications    = var.vm_specifications
  web_os_image         = var.web_os_image
  cluster_name         = var.cluster_name
  environment          = var.environment
  managedby            = var.managedby
  username             = var.username
  worker_count_by_zone = var.worker_count_by_zone
  ssh_public_key       = local.ssh_public_key
}

resource "local_file" "config_ansible" {
  content = templatefile("${path.module}/templates/hosts.tpl", {
    master_private_ips = module.compute.master_private_ips
    worker_private_ips = module.compute.worker_private_ips
    bastion_public_ip  = module.bastion.bastion_public_ip
    username           = var.username
    ssh_public_key     = local.ssh_public_key
  })
  filename = "${path.module}/../ansible/inventory/hosts.yaml"
  depends_on = [module.vpc, module.bastion, module.compute]
}

module "monitoring" {
  source = "./modules/monitoring"
  grafana_admin_password = var.grafana_admin_password
  grafana_node_port = var.grafana_node_port

  # kubernetes = 
  
  depends_on = [module.compute]
}


