resource "yandex_storage_bucket" "tf_state" {
  depends_on = [yandex_resourcemanager_folder_iam_member.sa_roles, time_sleep.wait_for_iam]
  bucket     = var.bucket
  folder_id  = var.folder_id
  access_key = yandex_iam_service_account_static_access_key.terraform_sa_key.access_key
  secret_key = yandex_iam_service_account_static_access_key.terraform_sa_key.secret_key

  anonymous_access_flags {
    read        = false
    list        = false
    config_read = false
  }

  default_storage_class   = "STANDARD"
  disabled_statickey_auth = false
  max_size                = 1073741824

  versioning {
    enabled = true
  }

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    Name      = "tfstate backet"
    ManagedBy = "Terraform"
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = yandex_kms_symmetric_key.key_bucket.id
        sse_algorithm     = "aws:kms"
      }
    }
  }
}
