---
all:
  hosts:
%{ for idx, ip in master_private_ips ~}
    k8s-master-${idx + 1}:
      ansible_host: ${ip}
      ansible_user: ${username}
      ansible_become: true
      ansible_python_interpreter: /usr/bin/python3
      ansible_ssh_common_args: '-o ProxyCommand="ssh -W %h:%p -i ${trimsuffix(ssh_public_key, ".pub")} ubuntu@${bastion_public_ip} -o StrictHostKeyChecking=no"'
      ip: ${ip}
      access_ip: ${ip}
%{ endfor ~}
%{ for idx, ip in worker_private_ips ~}
    k8s-worker-${idx + 1}:
      ansible_host: ${ip}
      ansible_user: ${username}
      ansible_become: true
      ansible_python_interpreter: /usr/bin/python3
      ansible_ssh_common_args: '-o ProxyCommand="ssh -W %h:%p -i ${trimsuffix(ssh_public_key, ".pub")} ubuntu@${bastion_public_ip} -o StrictHostKeyChecking=no"'
      ip: ${ip}
      access_ip: ${ip}
%{ endfor ~}
  children:
    kube_control_plane:
      hosts:
%{ for idx, ip in master_private_ips ~}
        k8s-master-${idx + 1}:
%{ endfor ~}
    kube_node:
      hosts:
%{ for idx, ip in master_private_ips ~}
        k8s-master-${idx + 1}:
%{ endfor ~}
%{ for idx, ip in worker_private_ips ~}
        k8s-worker-${idx + 1}:
%{ endfor ~}
    etcd:
      hosts:
%{ for idx, ip in master_private_ips ~}
        k8s-master-${idx + 1}:
%{ endfor ~}
    k8s_cluster:
      children:
        kube_control_plane:
        kube_node: 
