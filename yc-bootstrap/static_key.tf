resource "yandex_kms_symmetric_key" "key_bucket" {
  name              = "tfstate-key"
  description       = "KMS key for tfstate bucket encryption"
  default_algorithm = "AES_128"
  rotation_period   = "8760h"
  lifecycle {
    prevent_destroy = true
  }

}

// разрешить сервисному аккаунту работу с ключами
resource "yandex_kms_symmetric_key_iam_binding" "encrypter" {
  symmetric_key_id = yandex_kms_symmetric_key.key_bucket.id
  role             = "kms.keys.encrypterDecrypter"
  members          = ["serviceAccount:${yandex_iam_service_account.terraform-sa.id}"]
}

// создание статического ключа
resource "yandex_iam_service_account_static_access_key" "terraform_sa_key" {
  service_account_id = yandex_iam_service_account.terraform-sa.id
  description        = "static key for object storage"

  depends_on = [yandex_iam_service_account.terraform-sa, yandex_kms_symmetric_key.key_bucket]
}


# resource "yandex_kms_symmetric_key_iam_member" "sa_kms_roles" {
#   symmetric_key_id = yandex_iam_service_account.terraform-sa.id
#   role = "kms.keys.encrypterDecrypter"
#   member = "serviceAccount:${yandex_iam_service_account.terraform-sa.id}"
# }

resource "time_sleep" "wait_for_iam" {
  depends_on      = [yandex_resourcemanager_folder_iam_member.sa_roles]
  create_duration = "30s"
}
