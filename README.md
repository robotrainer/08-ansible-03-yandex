# Домашнее задание к занятию 3 «Использование Ansible»

## Подготовка к выполнению

1. Подготовьте в Yandex Cloud три хоста: для `clickhouse`, для `vector` и для `lighthouse`.
2. Репозиторий LightHouse находится [по ссылке](https://github.com/VKCOM/lighthouse).

## Основная часть

1. Допишите playbook: нужно сделать ещё один play, который устанавливает и настраивает LightHouse.
2. При создании tasks рекомендую использовать модули: `get_url`, `template`, `yum`, `apt`.
3. Tasks должны: скачать статику LightHouse, установить Nginx или любой другой веб-сервер, настроить его конфиг для открытия LightHouse, запустить веб-сервер.
4. Подготовьте свой inventory-файл `prod.yml`.
5. Запустите `ansible-lint site.yml` и исправьте ошибки, если они есть.
6. Попробуйте запустить playbook на этом окружении с флагом `--check`.
7. Запустите playbook на `prod.yml` окружении с флагом `--diff`. Убедитесь, что изменения на системе произведены.
8. Повторно запустите playbook с флагом `--diff` и убедитесь, что playbook идемпотентен.
9. Подготовьте README.md-файл по своему playbook. В нём должно быть описано: что делает playbook, какие у него есть параметры и теги.
10. Готовый playbook выложите в свой репозиторий, поставьте тег `08-ansible-03-yandex` на фиксирующий коммит, в ответ предоставьте ссылку на него.

---

### Как оформить решение задания

Выполненное домашнее задание пришлите в виде ссылки на .md-файл в вашем репозитории.

---

### Решение

**Описание**

Данный playbook выполняет установку и настройку ClickHouse, Vector и LightHouse на соответствующих хостах. Он скачивает необходимые пакеты, устанавливает их, настраивает конфигурационные файлы и управляет службами.

**Переменные**
```yml
clickhouse_version: версия ClickHouse для установки
clickhouse_packages: список пакетов ClickHouse для установки

vector_version: версия Vector для установки
vector_config_path: путь для конфигурационного файла Vector
clickhouse_host: Хост для ClickHouse

repo_lighthouse: URL репозитория Lighthouse
path_to_repo: путь для клонирования репозитория Lighthouse
lighthouse_host: хост для Lighthouse
lighthouse_port: порт для Lighthouse
lighthouse_access_log_name: Имя файла лога доступа для Lighthouse
```

**Установка и настройка ClickHouse**

Параметры
```yml
hosts: clickhouse
become: true
```

Хэндлеры
```
Start clickhouse service - Запускает сдужбу ClickHouse
Теги: clickhouse, start service
```

Задачи
```
Get clickhouse distrib - Скачивает дистрибутивы ClickHouse для архитектуры AMD64
Теги: clickhouse, distr

Update apt cache - Обновляет кэш APT

Install clickhouse packages - Устанавливает пакеты ClickHouse
Теги: clickhouse, distr
Notify: Start clickhouse service

Flush handlers - Выполняет все отложенные хэндлеры
Теги: clickhouse, start service

Wait for clickhouse-server to be ready - Ожидает, пока сервер ClickHouse станет доступен на порту 9000
Теги: clickhouse, wait

Create database - Создает базу данных logs в ClickHouse
Теги: clickhouse, db
```

**Установка и настройка Vector**

Параметры
```yml
hosts: vector
become: true
```

Хэндлеры
```
Start vector service - Запускает службу Vector
Теги: vector, restartservice
```

Задачи
```
Get vector distrib - Скачивает дистрибутив Vector для архитектуры AMD64
Теги: vector, distr

Update apt cache - Обновляет кэш APT

Install vector - Устанавливает пакет Vector с использованием dpkg
Теги: vector, distr

Deploy vector configuration - Развертывает конфигурационный файл Vector с использованием шаблона Jinja2
Теги: vector, config

Flush handlers - Выполняет все отложенные хэндлеры
Теги: vector, restartservice
```

**Установка и настройка Lighthouse**

Параметры
```yml
hosts: lighthouse
become: true
```

Хэндлеры
```
Restart Nginx - Перезапускает службу Nginx
Теги: restartservice, nginx
```

Задачи
```
Update apt cache - Обновляет кэш APT

Install Nginx - Устанавливает пакет Nginx
Теги: install, nginx

Start Nginx service - Запускает службу Nginx
Теги: service, nginx

Deploy Nginx configuration - Развертывает конфигурационный файл Nginx с использованием шаблона Jinja2
Теги: config, nginx

Install git - Устанавливает пакет Git
Теги: install, git

Clone Lighthouse repository - Клонирует репозиторий Lighthouse
Теги: git, clone

Deploy Lighthouse configuration - Развертывает конфигурационный файл Lighthouse с использованием шаблона Jinja2
Теги: config, nginx
```