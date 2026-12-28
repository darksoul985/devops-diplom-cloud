Author: S. Shitobokov
DevOps FSHDEVOPS-29

# Предварительная настройка
## 1. Подготовка облачной инфраструктуры в ЯО при помощи Terraform.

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

![bucket_create.png](screenshots/bucket_create.png)

# Ручное разворачивание с локальной машины
## 1. Деплой основной инфраструктуры

- создание 3 виртуальных машин Compute Cloud для создания Kubernetes-кластера в приватной сети + `bastion` в публичной сети.

```shell
cd production

$ terraform apply -target=module.vpc -auto-approve
$ terraform apply -target=module.bastion -auto-approve
$ terraform apply -target=module.compute -auto-approve
$ terraform apply -target=local_file.config_ansible -auto-approve
```

![compute_cloud.png](screenshots/compute_cloud.png)

### Взаимодействие с инфраструктурой через `bastion` выводиться в `output`

![output_infrastructure.png](screenshots/output_infrastructure.png)

## 2. Деплой k8s кластера

- `inventory.yaml` для `kubespray` сохраняется по пути `./ansible/inventory.yaml` от корня проекта в процессе создания инфраструктуры
- создаем конфигурацию с переменными
- kubespray разворачивает k8s кластер в `compute cloud`
- экспорт `kubeconfig` в переменную
- замена ipv4 с внутреннего не внешний в `kubreconfig`
- добавление мониторинга
- разворачивание своего приложения

![cd_ansible](screenshots/cd_ansible.png)

### kubespray settings

![inventory/all.yaml](screenshots/all_inventory.png)![k8-cluster](screenshots/k8-cluster.png)
![start_ansible](screenshots/start_ansible.png)![installed_k8s](screenshots/installed_k8s.png)

После создания кластера копируем настройки `kubectl` для управления с локальной машины:
![copy_kubeconfig](screenshots/copy_kubeconfig.png)
Для корректной работы kubectl с локальной машины перенаправляем на локальный поре

```
sed -i 's|https:<k8s_master_secret_ip>//:6443|https://127.0.0.1:6443|' ~/.kube/netologi_diplom/admin.conf

# запускаем ssh туннель через бастион
ssh -L 6443:<k8s_master_secret_ip>:6443 -N -J ubuntu@<bastion_public_ip> ubuntu@<k8s_master_secret_ip>

# задаем переменную для kubectl
export KUBECONFIG="${HOME}/.kube/netologi_diplom/admin.conf"
```

![kubectl_all_ns.png](screenshots/kubectl_all_ns.png)

С подключенным туннелем разворачиваем систему мониторинга через `terraform`:

```
terraform apply -target=module.monitoring
```

Аналогично `kubectl` пробрасываем порт через ssh для просмотра мониторинга на локальный порт:
![grafana.png](screenshots/grafana.png)

Запуск тестового приложения ([репозиторий](https://github.com/darksoul985/netology-test-app)):

```
 kubectl apply -f test-app
```

![kubectl_all_nodes](screenshots/kubectl_all_nodes.png)
![test-app](screenshots/test-app.png)
![kubectl_test_pods](screenshots/kubectl_test_pods.png)

## 3. Разворачивание балансировщика нагрузки

Разворачивание балансировщика для приложения и мониторинга:

```shell
terraform apply -target=module.balancer
```

## 4. Разворачивание GitLab для CI/CD

Последовательно разворачивает GitLab из образа, пробрасываем базовые настройки, загружаем свое приложение в созданный репозиторий:

```shell
terraform apply -target=module.gitlab
```

Подключаемся к ВМ для чтения пароля автосозданного пароля и меняем его:

```shell
sudo cat /etc/gitlab/initial_root_password
```

### Настройка ssh конфига

```
Host: 8.8.8.8
	HostName: 8.8.8.8
	User: git-user
	IndentityFile path
	IdentitiesOnly=yes
```

##
6. Деплой `GitLab runner`

Настраивается `Gitlab runner`, передаются секреты и запускается `runner`

```shell
terraform apply -target=module.gitlab_runner
```

# CI/CD pipline для инфраструктуры
Размещен в .github/workflows/terraform.yaml