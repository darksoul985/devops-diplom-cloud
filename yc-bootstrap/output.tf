output "bucket_name" {
  value       = yandex_storage_bucket.tf_state.bucket
  description = "S3 bucket name"
}
output "access_key" {
  value       = yandex_iam_service_account_static_access_key.terraform_sa_key.access_key
  description = "Access key S3"
  sensitive   = true
}

output "secret_key" {
  value       = yandex_iam_service_account_static_access_key.terraform_sa_key.secret_key
  description = "Access key S3"
  sensitive   = true
}

output "service_account_id" {
  value       = yandex_iam_service_account.terraform-sa.id
  description = "Service account ID"
}

output "registry_id" {
  value       = yandex_container_registry.diplom.id
  description = "Container Registry ID"
}
