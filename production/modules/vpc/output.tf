output "vpc_id" {
  description = "VPC ID"
  value       = yandex_vpc_network.main_network.id
}

output "vpc_name" {
  description = "VPC name"
  value       = yandex_vpc_network.main_network.name
}

output "vpc_subnet_id" {
  description = "VPC name"
  value       = { for k, v in yandex_vpc_subnet.privat_subnet : k => [v.zone, v.id] }
}

output "bastion_subnet_id" {
  description = "Bastion subnet ID (no NAT route table)"
  value = yandex_vpc_subnet.bastion_subnet.id
}
