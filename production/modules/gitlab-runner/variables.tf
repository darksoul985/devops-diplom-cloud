variable "runner_token" {
  type = string
  description = "Gitlab Runner registration token"
  sensitive = true
}

variable "gitlab_url" {
  description = "Gitlab instance URL"
  type = string
}

variable "namespace" {
  description = "Kubernetes namespace for Gitlab Runner"
  type = string
  default = "gitlab-runner"
}

variable "tags" {
  description = "Tags for the runner"
  type = string
  default = "final"
}

variable "image_tag" {
  description = "Gitlab Runner image tag"
  type = string
  default = "alpine"
}
