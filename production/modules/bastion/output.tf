output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = yandex_compute_instance.bastion.network_interface[0].nat_ip_address
}

output "bastion_private_ip" {
  description = "Private IP of bastion host"
  value       = yandex_compute_instance.bastion.network_interface[0].ip_address
}

output "bastion_ssh_command" {
  description = "SSH command to connect to bastion"
  value       = "ssh -i ${trimsuffix(var.ssh_public_key, ".pub")} ${var.username}@${yandex_compute_instance.bastion.network_interface[0].nat_ip_address}"
}
