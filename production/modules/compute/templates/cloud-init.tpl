#cloud-config
package_update: true
package_upgrade: false

hostname: ${hostname}
preserve_hostname: true

packages:
  - curl
  - wget
  - git
  - htop
  - net-tools
  - ca-certificates
  - apt-transport-https
  - gnupg
  - lsp-release
  - software-properties-common

users:
  - name: ${username}
    groups: sudo
    sudo: ["ALL=(ALL) NOPASSWD:ALL"]
    shell: /bin/bash
    ssh_authorized_keys:
      - ${ssh_public_key_content}

runcmd:
  - hostnamectl set-hostname ${hostname}
  - echo "export KUBECONFIG=/etc/kubernetes/admin.conf" >> /etc/profile
  - echo "nameserver 8.8.8.8" >> /etc/resolv.conf
  - echo "nameserver 1.1.1.1" >> /etc/resolv.conf
  - chattr +i /etc/resolv.conf 2>/dev/null || true
