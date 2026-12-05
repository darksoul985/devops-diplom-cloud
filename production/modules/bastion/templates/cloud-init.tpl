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

users:
  - name: ${username}
    groups: sudo
    sudo: ["ALL=(ALL) NOPASSWD:ALL"]
    shell: /bin/bash
    ssh_authorized_keys:
      - ${ssh_public_key_content}

runcmd:
  - echo "export KUBECONFIG=/etc/kubernetes/admin.conf" >> /etc/profile
  - hostnamectl set-hostname bastion
