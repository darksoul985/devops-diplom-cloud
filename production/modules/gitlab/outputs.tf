output "gitlab_url" {
  description = "Gitlab public URL"
  value = "http://${yandex_compute_instance.gitlab.network_interface[0].nat_ip_address}"
}

output "gitlab_public_ip" {
  description = "Gitlab public IP address VM"
  value = yandex_compute_instance.gitlab.network_interface[0].nat_ip_address
}
