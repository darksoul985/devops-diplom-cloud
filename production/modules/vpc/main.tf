resource "yandex_vpc_network" "main_network" {
  name        = var.vpc_name
  description = "VPC for Kubernetes cluster"

  labels = {
    environment = var.environment
    managed_by  = var.managedby
    purpose     = "kubernetes"
  }
}


# Создаём NAT-шлюз для доступа к интернету вм в приватной сети
resource "yandex_vpc_gateway" "nat_gw" {
  name = "${var.cluster_name}-nat-gw"
  shared_egress_gateway {}

  # TODO поменять на true

  lifecycle {
    prevent_destroy = false
  }
}

# Создаём таблицу маршрутизации и направляем весь трафик в шлюз
resource "yandex_vpc_route_table" "nat_rt" {
  name       = "${var.vpc_name}-nat-route"
  network_id = yandex_vpc_network.main_network.id # ID вашей сети

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gw.id
  }
  labels = {
    environment = var.environment
    managed_by  = var.managedby
  }
}


resource "yandex_vpc_subnet" "privat_subnet" {
  for_each = { for sub in var.vpc_subnets : sub.name => sub }

  name           = "${var.vpc_name}-${each.value.name}"
  zone           = each.value.zone
  network_id     = yandex_vpc_network.main_network.id
  v4_cidr_blocks = [each.value.cidr]
  route_table_id = yandex_vpc_route_table.nat_rt.id

  labels = {
    environment = var.environment
    managed_by  = var.managedby
  }
}

resource "yandex_vpc_subnet" "bastion_subnet" {
  name = "${var.vpc_name}-${var.bastion_subnet.name}"
  zone = var.bastion_subnet.zone
  network_id = yandex_vpc_network.main_network.id
  v4_cidr_blocks = [var.bastion_subnet.cidr]

  labels = {
    environment = var.environment
    managed_by = var.managedby
  }
}
