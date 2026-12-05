global:
  env:
    - name: HOME
      value: /tmp
    - name: GIT_CONFIG_NOSYSTEM
      value: "true"
    - name: GIT_SSL_NO_VERIFY
      value: "true"
gitlabUrl: ${gitlab_url}
runnerToken: ${runner_token}

rbac:
  create: true

runners:
  config: |
    [[runners]]
      name = "k8s-runner"
      [runners.kubernetes]
        namespace = "${namespace}"
        image = "${image_tag}"
        privileged = false
        [[runners.kubernetes.env]]
          name = "HOME"
          value = "/tmp"
        [[runners.kubernetes.env]]
          name = "GIT_CONFIG_NOSYSTEM"
          value = "true"
        [[runners.kubernetes.env]]
          name = "GIT_SSL_NO_VERIFY"
          value = "true"
  tags: "${tags}"
  protected: true
  locked: true
