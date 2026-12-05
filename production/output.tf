output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_name" {
  description = "VPC name"
  value       = module.vpc.vpc_name
}

output "vpc_subnet_id" {
  description = "VPC name"
  value       = module.vpc.vpc_subnet_id
}

output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = module.bastion.bastion_public_ip
}

output "bastion_private_ip" {
  description = "Private IP of bastion host"
  value       = module.bastion.bastion_private_ip
}

output "bastion_ssh_command" {
  description = "SSH command to connect to bastion"
  value       = module.bastion.bastion_ssh_command
}

output "subnets_by_zone" {
  description = "Subnets by ID"
  value       = module.compute.subnets_by_zone
}

output "master_public_ips" {
  description = "Public IPs of master nodes"
  value       = try(module.compute.master_public_ips, [])
}

output "master_private_ips" {
  description = "Private IPs of master nodes"
  value       = module.compute.master_private_ips
}

output "worker_public_ips" {
  description = "Public IPs of worker nodes"
  value       = try(module.compute.worker_public_ips, [])
}

output "worker_private_ips" {
  description = "Private IPs of worker nodes"
  value       = try(module.compute.worker_private_ips, [])
}

output "web_app_lb_ip" {
  description = "External IP of web application load balancer"
  value = try(module.balancer.web_app_balancer_ip, "Load balancer not deployed yet")
}

output "grafana_lb_ip" {
  description = "External IP of Grafana load balancer"
  value = try(module.balancer.grafana_balancer_ip, "Load balancer not deployed yet")
}

output "ssh_to_master_via_bastion" {
  description = "SSH to master via bastion"
  value = try(
    "ssh -i ${trimsuffix(local.ssh_public_key, ".pub")} -J ${var.username}@${module.bastion.bastion_public_ip} ${var.username}@${module.compute.master_private_ips[0]}",
    "Master nodes not deployed yet"
  )
}

output "ssh_to_worker_via_bastion" {
  description = "SSH to worker via bastion"
  value = try(
    "ssh -i ${trimsuffix(local.ssh_public_key, ".pub")} -J ${var.username}@${module.bastion.bastion_public_ip} ${var.username}@${module.compute.worker_private_ips[0]}",
    "Worker nodes not deployed yet"
  )
}

output "grafana_url" {
  description = "Monitoring Grafana URL"
  value       = try(module.monitoring.grafana_url, "")
}


output "gitlab_url" {
  description = "Gitlab public URL"
  value = try(module.gitlab.gitlab_url, "Gitlab not deployed yet")
}

output "gitlab_public_ip" {
  description = "Gitlab public IP address VM"
  value = try(module.gitlab.gitlab_public_ip, "Gitlab not deployed yet")
}
