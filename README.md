# Развёртывание веб-приложения в облачной среде AWS

## Содержание

1. [Описание лабораторной работы](#описание-лабораторной-работы)
2. [Постановка задачи](#постановка-задачи)
3. [Цель работы](#цель-работы)
4. [Задание 0. Подготовка среды](#задание-0-подготовка-среды)
5. [Задание 1. Создание IAM группы и пользователя](#задание-1-создание-iam-группы-и-пользователя)
6. [Задание 2. Настройка Zero-Spend Budget](#задание-2-настройка-zero-spend-budget)
7. [Задание 3. Создание и запуск EC2 экземпляра](#задание-3-создание-и-запуск-ec2-экземпляра)
8. [Задание 4. Логирование и мониторинг](#задание-4-логирование-и-мониторинг)
9. [Задание 5. Подключение к EC2 инстансу по SSH](#задание-5-подключение-к-ec2-инстансу-по-ssh)
10. [Задание 6b. Развёртывание веб-сайта на PHP](#задание-6b-развёртывание-веб-сайта-на-php)
11. [Задание 7. Завершение работы и удаление ресурсов](#задание-7-завершение-работы-и-удаление-ресурсов)
12. [Вывод](#вывод)
13. [Веблиография](#веблиография)
14. [Приложения](#приложения)

---

## Описание лабораторной работы

В рамках лабораторной работы выполнялось развертывание и настройка веб-приложения в облачной среде **Amazon Web Services (AWS)**. Работа включала создание инфраструктуры с нуля: настройку пользователей и прав доступа, запуск виртуального сервера, конфигурацию сетевой безопасности, установку веб-сервера и публикацию PHP-сайта.

---

## Постановка задачи

Необходимо было развернуть веб-приложение в облачной среде AWS, выполнив следующие действия:

- Создать и настроить IAM пользователя с необходимыми правами доступа
- Обеспечить контроль расходов с помощью **Zero-Spend Budget**
- Запустить виртуальный сервер **EC2**
- Настроить правила безопасности (**Security Group**)
- Установить и настроить веб-сервер **Nginx** и **PHP-FPM**
- Развернуть PHP-сайт на сервере
- Подключиться к серверу по **SSH** с использованием ключей
- Проверить работу веб-приложения в браузере

Основное внимание уделялось практическому освоению базовых облачных сервисов, принципов безопасности, а также процессу развертывания веб-приложений на удалённой виртуальной машине.

---

## Цель работы

Ознакомление с основами работы облачной платформы **AWS**, настройкой пользователей **IAM**, запуском виртуальной машины **EC2**, настройкой веб-сервера **Nginx** и подключением к серверу по **SSH**.

---

## Задание 0. Подготовка среды

**Amazon Web Services (AWS)** — облачная платформа, предоставляющая вычислительные мощности, хранение данных, сетевые сервисы и инструменты мониторинга.

### Шаг 1. Создание аккаунта

Создала аккаунт AWS на официальном сайте платформы.

**Account ID:** `523271873433`

### Шаг 2. Выбор региона

Выбрала регион для работы: **EU (Frankfurt)** — `eu-central-1`

Регион выбран близкий к Европе для оптимизации задержки (latency) и локального хранения данных.

<img width="1046" height="505" alt="image" src="https://github.com/user-attachments/assets/ed0025e7-4e35-4c16-9392-b51488d94aed" />

---

## Задание 1. Создание IAM группы и пользователя

**IAM** (Identity and Access Management) — это сервис для управления доступом в AWS. Здесь создаются пользователи, группы и политики (наборы прав).

### Шаг 1. Создание группы с правами администратора

Создала группу с названием `Admins` и назначила ей политику `AdministratorAccess`.

> **Что делает политика AdministratorAccess?**  
> Политика `AdministratorAccess` предоставляет пользователю или группе полный доступ ко всем сервисам и ресурсам AWS. Пользователь может создавать, изменять и удалять любые ресурсы в аккаунте.

<img width="1046" height="505" alt="image" src="https://github.com/user-attachments/assets/f9177a4d-268c-47e9-911c-1a621d4f2c8d" />

### Шаг 2. Создание пользователя

Создала пользователя с именем `cloudstudent` и связала его с группой `Admins`.

Затем вышла из root-аккаунта и произвела вход под новым пользователем.

<img width="1046" height="505" alt="image" src="https://github.com/user-attachments/assets/d007e96a-7149-467d-bad2-7b24201c69bd" />
<img width="1046" height="505" alt="image" src="https://github.com/user-attachments/assets/542cdf60-134b-4b3d-b4ca-bef11de1647c" />
<img width="1046" height="505" alt="image" src="https://github.com/user-attachments/assets/dbff891c-7e09-44c2-9d93-d1bd9df54124" />

### Шаг 3. Вход в консоль AWS

Перешла по ссылке для входа в консоль:

```
https://523271873433.signin.aws.amazon.com/console
```

Вошла в систему под логином и паролем нового пользователя `cloudstudent`.

<img width="1046" height="344" alt="image" src="https://github.com/user-attachments/assets/b4ccf1dc-e54d-4473-82a7-c8b91c3ea68f" />

---

## Задание 2. Настройка Zero-Spend Budget

### Шаг 1. Создание бюджета

Создала лимит `Zero spend budget` для контроля расходов.

> **Zero-Spend Budget** — это бюджет AWS с лимитом расходов **$0**. Он используется для уведомления пользователя при появлении любых затрат в аккаунте AWS и помогает избежать случайных расходов.

<img width="1185" height="598" alt="image" src="https://github.com/user-attachments/assets/e469a554-ed1d-447d-81a5-9253446437a3" />

---

## Задание 3. Создание и запуск EC2 экземпляра

### Шаг 1. Заполнение параметров и создание Key Pair

Заполнила параметры для запуска виртуальной машины и создала **Key Pair**.

> **Key Pair** — криптографическая пара ключей, используемая для безопасного подключения к EC2-инстансу по SSH. Публичный ключ хранится в AWS, а приватный ключ находится у пользователя локально.

**Параметры экземпляра:**
- **Операционная система:** Amazon Linux 2023
- **Тип инстанса:** t3.micro (в рамках Free Tier)
- **Регион:** EU (Frankfurt) — eu-central-1

<img width="1044" height="742" alt="image" src="https://github.com/user-attachments/assets/311641e8-8a20-4434-9ac2-52b4e1da1640" />
<img width="780" height="749" alt="image" src="https://github.com/user-attachments/assets/4bf0d8d5-ae5e-4f10-ba06-5a153677a46d" />

### Шаг 2. Создание группы безопасности

Создала новую **Security Group** с двумя правилами:

| Тип трафика | Протокол | Порт | Источник |
|---|---|---|---|
| HTTP | TCP | 80 | 0.0.0.0/0 (любой IP) |
| SSH | TCP | 22 | Мой текущий IP |

**Назначение:**
- **HTTP (80):** Разрешить входящий трафик с любого IP-адреса для доступа к веб-сайту
- **SSH (22):** Разрешить входящий SSH трафик только с вашего текущего IP-адреса для безопасного подключения

<img width="1042" height="768" alt="image" src="https://github.com/user-attachments/assets/ebd11d0d-0907-4659-87ed-67b97c730100" />

### Шаг 3. User Data скрипт

В поле **User Data** добавила скрипт автоматической настройки:

```bash
#!/bin/bash
sudo dnf update -y
sudo dnf install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx
```

> **Что такое User Data?**  
> User Data — это сценарий автоматической настройки EC2-инстанса, который выполняется при первом запуске виртуальной машины. Он используется для автоматической установки программ и конфигурации системы без необходимости ручного подключения.

> **Для чего используется Nginx?**  
> Nginx — это веб-сервер, используемый для обработки HTTP-запросов и публикации веб-сайтов и веб-приложений. Он известен своей производительностью и низким потреблением ресурсов.

<img width="702" height="420" alt="image" src="https://github.com/user-attachments/assets/ef3fbab0-cd74-4d55-b47c-5fac144f60c8" />

### Шаг 4. Запуск инстанса

Нажала **Launch instance** для запуска виртуальной машины.

**Результат:** Инстанс успешно запущен. **Public IP:** `18.156.121.99`

<img width="1038" height="463" alt="image" src="https://github.com/user-attachments/assets/91fb7af1-0095-46fe-8fda-d9425e1b22fd" />
<img width="1038" height="439" alt="image" src="https://github.com/user-attachments/assets/55f67e8f-3b9a-416c-9332-b61410803db0" />
<img width="1038" height="439" alt="image" src="https://github.com/user-attachments/assets/9f01e35f-32c6-4bdf-bb95-0c3506b00125" />

---

## Задание 4. Логирование и мониторинг

### Шаг 1. Проверка статуса инстанса

Проверила, чтобы все проверки (Status Checks) прошли успешно.

<img width="1045" height="366" alt="image" src="https://github.com/user-attachments/assets/9c2bf2a1-3bb2-49d3-96d3-fb87d9a91f71" />

### Шаг 2. Вкладка Monitoring

Открыла вкладку **Monitoring** и проверила метрики.

**Параметры мониторинга:**
- **Тип:** Basic Monitoring (по умолчанию)
- **Интервал отправки метрик:** каждые 5 минут
- **Доступные графики:**
  - CPU Utilization (использование процессора)
  - Network traffic (сетевой трафик)
  - Disk I/O (дисковая активность)
  - Status checks (проверки статуса)

<img width="1045" height="319" alt="image" src="https://github.com/user-attachments/assets/5ad53c62-83ec-4afd-a417-becb3e5df6b5" />

### Шаг 3. Детализированный мониторинг

> **В каких случаях важно включать детализированный мониторинг?**
> 
> - При нагрузочном тестировании системы
> - При работе production-сервисов
> - При необходимости точного анализа краткосрочных скачков нагрузки
> - При отладке производительности приложений

Детализированный мониторинг обеспечивает данные метрик каждую минуту вместо стандартных 5 минут, что позволяет более точно отслеживать краткосрочные изменения.

<img width="1093" height="406" alt="image" src="https://github.com/user-attachments/assets/4bfa579f-f844-4b2f-9f56-2fd619fa7509" />

### Шаг 4. Системные логи

Просмотрела системные логи инстанса для диагностики.

<img width="1030" height="513" alt="image" src="https://github.com/user-attachments/assets/379d174d-27a5-478b-9fcf-c8d43e979d28" />

### Шаг 5. Instance Screenshot

Просмотрела снимок экрана инстанса через опцию **Instance Screenshot**.

<img width="886" height="733" alt="image" src="https://github.com/user-attachments/assets/0bee1c54-32c6-4396-859e-95fbf35fa986" />

---

## Задание 5. Подключение к EC2 инстансу по SSH

> **Почему в AWS нельзя использовать пароль для входа по SSH?**
> 
> Это небезопасно. Пароль можно подобрать или украсть, особенно если сервер доступен из интернета. Поэтому AWS использует SSH-ключи — это пара криптографических ключей (приватный и публичный), которые гораздо надёжнее.
> 
> Доступ к серверу возможен только при наличии правильного приватного ключа, поэтому такой способ защищает инстансы от взлома и автоматических атак.

**Команда подключения:**

```bash
ssh -i ./nadiaianchiuk-keypair.pem ec2-user@18.156.121.99
```

---

## Задание 6b. Развёртывание веб-сайта на PHP

### Шаг 1. Подготовка проекта

**Специализация:** Frontend & Backend разработка.

Подготовила простой PHP-сайт с тремя страницами на тему **книг** и развернула его на EC2-инстансе.

**Структура проекта:**
```
index.php
about.php
contact.php
includes/
├── header.php
└── footer.php
assets/
└── css/
    └── style.css
mywebsite.conf
```
<img width="886" height="341" alt="image" src="https://github.com/user-attachments/assets/bccb9180-60c1-4041-ad8c-8a06efc4276a" />

### Шаг 2. Копирование файлов на сервер

Использовала команду `scp` (Secure Copy) для передачи файлов проекта на сервер по SSH.

```bash
scp -i ./nadiaianchiuk-keypair.pem -r \
  ./index.php \
  ./about.php \
  ./contact.php \
  ./includes \
  ./assets \
  ec2-user@18.156.121.99:/tmp/php-website
```

**Почему `/tmp/php-website`?** Во временную директорию копируются файлы в первую очередь, потому что пользователь `ec2-user` не имеет прав на прямую запись в системную директорию `/usr/share/nginx/html`.

### Шаг 3. Подключение к инстансу

Подключилась к EC2-инстансу по SSH:

```bash
ssh -i ./nadiaianchiuk-keypair.pem ec2-user@18.156.121.99
```

### Шаг 4. Установка необходимых компонентов

На сервере установила требуемые компоненты:

```bash
sudo dnf -y install nginx php php-fpm
sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl enable php-fpm
sudo systemctl start php-fpm
```

**Назначение сервисов:**

| Сервис | Назначение |
|---|---|
| **nginx** | Веб-сервер, обрабатывающий HTTP-запросы |
| **php** | Язык программирования для серверной части |
| **php-fpm** | FastCGI Process Manager — интерпретатор PHP-кода |

### Шаг 5. Создание конфигурационного файла Nginx

Создала конфигурационный файл `mywebsite.conf`:

```nginx
server {
    listen 80;
    server_name _;

    root /usr/share/nginx/html;
    index index.php index.html index.htm;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~ \.php$ {
        try_files $uri =404;
        include fastcgi_params;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        fastcgi_pass unix:/run/php-fpm/www.sock;
    }

    location ~ /\.(?!well-known).* {
        deny all;
    }
}
```

**Объяснение конфигурации:**

- `listen 80;` — Сервер слушает порт 80 (стандартный HTTP порт)
- `server_name _;` — Конфиг подходит для любого имени хоста
- `root /usr/share/nginx/html;` — Корневая директория сайта
- `index index.php index.html index.htm;` — Стартовые файлы сайта
- `location / { try_files $uri $uri/ =404; }` — Проверка существования файла/директории
- `location ~ \.php$ { ... }` — PHP-файлы передаются в php-fpm для обработки
- `include fastcgi_params;` — Подключение стандартных параметров FastCGI
- `fastcgi_pass unix:/run/php-fpm/www.sock;` — Сокет для взаимодействия с php-fpm
- `location ~ /\.(?!well-known).* { deny all; }` — Запрет доступа к скрытым файлам

### Шаг 6. Копирование конфига на сервер

Перенесла конфигурационный файл на сервер:

```bash
scp -i ~/Downloads/nadiaianchiuk-keypair.pem mywebsite.conf \
    ec2-user@18.156.121.99:/tmp
```

Затем переместила его в системную директорию конфигураций:

```bash
ssh -i ~/Downloads/nadiaianchiuk-keypair.pem ec2-user@18.156.121.99 \
    "sudo mv /tmp/mywebsite.conf /etc/nginx/conf.d/"
```

### Шаг 7. Развёртывание файлов сайта

Создала директорию для сайта и скопировала туда файлы:

```bash
sudo mkdir -p /usr/share/nginx/html
sudo cp -r /tmp/php-website/* /usr/share/nginx/html/
```

### Шаг 8. Перезапуск сервисов

Для применения всех изменений перезапустила сервисы:

```bash
sudo systemctl restart php-fpm
sudo systemctl restart nginx
```

### Шаг 9. Проверка в браузере

Открыла сайт в браузере по адресу:

```
http://18.156.121.99/
```

**Результат:** Сайт загрузился корректно, все страницы отображались правильно, что подтвердило успешное развертывание PHP-приложения.

**Исходный код проекта:** https://github.com/NadiaYanchuk/cloud-computing-USM

<img width="886" height="443" alt="image" src="https://github.com/user-attachments/assets/0ad80303-8b0e-42fa-bf9e-a2620eb9d603" />

---

## Задание 7. Завершение работы и удаление ресурсов

### Шаг 1. Остановка виртуальной машины

Остановила запущенную виртуальную машину используя AWS Console.

> **Чем «Stop» отличается от «Terminate»?**
>
> - **Stop** — просто выключает виртуальную машину, при этом её данные сохраняются и её можно снова запустить. Взимается небольшая плата за хранение EBS-тома.
> - **Terminate** — полностью удаляет инстанс вместе с данными (если EBS не настроена на сохранение), и восстановить его уже нельзя. Плата за вычисления прекращается.

Для лабораторной работы выбрана опция **Stop**, чтобы сохранить возможность повторного запуска и анализа.

---

## Вывод

В ходе выполнения лабораторной работы были получены практические навыки работы с облачной платформой AWS. Была создана и настроена инфраструктура, включающая виртуальный сервер EC2, систему управления доступом IAM и сетевые правила безопасности.
Также был успешно развернут веб-сервер Nginx с поддержкой PHP, а веб-приложение корректно опубликовано и доступно через браузер. Дополнительно были изучены базовые механизмы мониторинга и логирования AWS, а также принципы безопасного подключения к серверу через SSH с использованием ключей.
Работа позволила понять полный цикл развертывания веб-приложения в облаке - от создания инфраструктуры до публикации сайта в интернете.

---

## Веблиография

1. **AWS Official Documentation - EC2 Overview**  
   https://docs.aws.amazon.com/ec2/

2. **AWS Identity and Access Management (IAM) Guide**  
   https://docs.aws.amazon.com/iam/

3. **Nginx Documentation**  
   https://nginx.org/en/docs/

4. **PHP-FPM Documentation**  
   https://www.php.net/manual/en/install.fpm.php

5. **IT-Grad Blog - IaaS инфраструктура как сервис**  
   https://www.it-grad.ru/blog/iaas-infrastruktura-kak-servis

6. **AWS Free Tier и Billing Budgets**  
   https://aws.amazon.com/aws-cost-management/aws-budgets/

---

## Приложения

### A. Исходный код проекта

**Репозиторий GitHub:**  
https://github.com/NadiaYanchuk/cloud-computing-USM

### B. Структура файлов проекта

```
cloud/
├── index.php
├── about.php
├── contact.php
├── includes/
│   ├── header.php
│   └── footer.php
├── assets/
│   └── css/
│       └── style.css
├── mywebsite.conf
├── deploy_to_ec2.sh
├── setup_server.sh
├── DEPLOY.md
└── README.md
```

### C. Список использованных команд

**Копирование файлов на сервер:**
```bash
scp -i ./nadiaianchiuk-keypair.pem -r ./index.php ./about.php ./contact.php ./includes ./assets ec2-user@18.156.121.99:/tmp/php-website
```

**Подключение по SSH:**
```bash
ssh -i ./nadiaianchiuk-keypair.pem ec2-user@18.156.121.99
```

**Установка сервисов:**
```bash
sudo dnf -y install nginx php php-fpm
```

**Управление сервисами:**
```bash
sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl restart nginx
```

---

**Автор:** Ianciuc Nadejda (IAFR2302)
