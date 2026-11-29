output "subnets_by_zone" {
  description = "Subnets by zone"
  value       = local.subnets_by_zone
}

output "master_private_ips" {
  description = "Private IPs of master nodes"
  value       = yandex_compute_instance.master[*].network_interface[0].ip_address
}

output "worker_private_ips" {
  description = "Private IPs of worker nodes"
  value       = [for vm in yandex_compute_instance.worker : vm.network_interface[0].ip_address]
}

output "master_ids" {
  description = "IDs of master nodes"
  value       = yandex_compute_instance.master[*].id
}

output "worker_ids" {
  description = "IDs of worker nodes"
  value       = { for k, vm in yandex_compute_instance.worker : k => vm.id }
}

output "master_subnet_ids" {
  description = "Subnet IDs of master nodes"
  value       = yandex_compute_instance.master[*].network_interface.0.subnet_id
}

output "worker_subnet_ids" {
  description = "Subnet IDs of worker nodes"
  value       = { for k, vm in yandex_compute_instance.worker : k => vm.network_interface.0.subnet_id }
}
