Author: S. Shitobokov
DevOps FSHDEVOPS-29

# 1. Подготовка облачной инфраструктуры в ЯО при помощи Terraform.

- создание s3 бакета для хранения remote state
- создание сервисного аккаунта
- назначение ролей в каталоге

> [!info] Для корректного подключения к провайдеру в переменные среды необходимо сохранить IAM токен действующего сервисного аккаунта с правами администратора
>
> ```shell
>  export YC_TOKEN=$(yc iam create-token --impersonate-service-account-id <iam-id>)
> ```

```shell
cd yc-bootstrap
terraform init
terrafrom apply
```

### Сохраняем доступы для s3

```shell
mkdir -p ~/.aws
{\n  echo "[default]"\n  echo "aws_access_key_id = $(terraform output -raw access_key)"\n  echo "aws_secret_access_key = $(terraform output -raw secret_key)"\n} > ~/.aws/credentials
chmod 600 ~/.aws/credentials
```

### State production сохраняется в бакет

![bucket_create.png](bucket_create.png)

# 2. Деплой основной инфраструктуры

- создание 3 виртуальных машин Compute Cloud для создания Kubernetes-кластера в приватной сети + `bastion` в публичной сети.

```shell
cd production

$ terraform apply -target=modile.vpc -auto-approve
$ terraform apply -target=modile.baston -auto-approve
$ terraform apply -target=modile.compute -auto-approve
$ terraform apply -target=local_file.host_yaml -auto-approve
```

![compute_cloud.png](compute_cloud.png)

### Взаимодействие с инфраструктурой через `bastion` выводиться в `output`
![output_infrastructure.png][output_infrastructure.png]

# Деплой k8s кластера
- `inventory.yaml` для `kubespray` сохраняется по пути `./ansible/inventory.yaml` от корня проекта в процессе создания инфраструктуры
- создаем конфигурацию с переменными
- kubespray разворачивает k8s кластер в `compute cloud`
- экспорт `kubeconfig` в переменную
- замена ipv4 с внутреннего не внешний в `kubreconfig`
- добавление мониторинга
- разворачивание своего приложения
![cd_ansible][cd_ansible.png]

### kubespray settings
![inventory/all.yaml][all_inventory.png]![k8-cluster][k8-cluster.png]
![start_ansible][start_ansible.png]![installed_k8s][installed_k8s.png]

После создания кластера копируем настройки `kubectl` для управления с локальной машины:
![copy_kubeconfig][copy_kubeconfig.png]
![[k8-nodes.png]]



