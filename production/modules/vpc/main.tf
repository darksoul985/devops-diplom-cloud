resource "yandex_vpc_network" "main_network" {
  name = var.vpc_name
}

resource "yandex_vpc_subnet" "main_subnet" {
  for_each = {for sub in var.vpc_subnets : sub.name => sub }

  name           = "${var.vpc_name}-${each.value.name}"
  zone           = each.value.zone
  network_id     = yandex_vpc_network.main_network.id
  v4_cidr_blocks = [each.value.cidr]
}

