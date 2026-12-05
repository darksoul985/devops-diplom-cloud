#cloud-config

bootcmd:
  - mkdir -p /etc/gitlab/gitlab.rb.d

datasource:
  Ec2:
    strict_id: false
ssh_pwauth: no

users:
  - name: ${username}
    sudo: ALL=(ALL) NOPASSWD:ALL
    shell: /bin/bash
    ssh_authorized_keys:
      - ${ssh_public_key_content}

package_update: false

write_files:
  # Основной конфиг GitLab 
  - path: /etc/gitlab/gitlab.rb.d/90-custom.rb
    permissions: '0600'
    content: |
      # external_url 'https://gitlab.example.com'

      # Встроенный nginx GitLab 
      nginx['enable'] = true
      nginx['listen_port'] = 80
      nginx['listen_https'] = false
      nginx['redirect_http_to_https'] = false
      nginx['client_max_body_size'] = '0'

      # Общие параметры
      gitlab_rails['gitlab_shell_ssh_port'] = 22
      gitlab_rails['time_zone'] = 'Europe/Moscow'
      gitlab_rails['backup_keep_time'] = 604800
      prometheus_monitoring['enable'] = false

  # Swap — на 8 ГБ RAM при сборке крупных проектов без него бывает OOM
  - path: /etc/systemd/system/gitlab-swap.service
    permissions: '0644'
    content: |
      [Unit]
      Description=Swap file for GitLab
      After=network.target
      [Service]
      Type=oneshot
      RemainAfterExit=yes
      ExecStart=/bin/sh -c 'test -f /swapfile || (fallocate -l 4G /swapfile && chmod 600 /swapfile && mkswap /swapfile)'
      ExecStart=/sbin/swapon /swapfile
      [Install]
      WantedBy=multi-user.target

runcmd:
  - [ sh, -c, "grep -q 'gitlab.rb.d' /etc/gitlab/gitlab.rb || echo \"from_file '/etc/gitlab/gitlab.rb.d/90-custom.rb'\" >> /etc/gitlab/gitlab.rb" ]
  - [ systemctl, daemon-reload ]
  - [ systemctl, enable, --now, gitlab-swap.service ]
  - [ gitlab-ctl, reconfigure ]
  - [ sh, -c, "gitlab-ctl status > /var/log/gitlab-first-boot.log 2>&1" ]
