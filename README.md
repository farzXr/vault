# HashiCorp Vault - Автоматизированная настройка

Проект предоставляет автоматизированную настройку HashiCorp Vault с использованием Makefile для управления всем процессом развертывания и конфигурации.

## 📋 Требования

- **HashiCorp Vault** (версия 1.10+)
- **Make** (утилита для выполнения команд)
- **OpenSSL** (для создания SSL сертификатов)
- **Bash** (для выполнения скриптов)

## 🚀 Быстрый старт

Для полной настройки Vault выполните одну команду:

```commandline
make setup
```

Или вручную выполните все шаги по порядку:

```commandline
make create_ssl    # Создание SSL сертификатов
make start_vault   # Запуск сервера Vault
make init_vault    # Инициализация Vault
make unseal_vault  # Распечатывание Vault
make first_login   # Вход с root токеном
make enable_auth   # Включение аутентификации
make enable_secrets # Включение хранилища секретов
make enable_audit  # Включение аудита
make write_policies # Создание политик доступа
make write_users   # Создание пользователей
```

📁 Структура проекта

```commandline
vault-setup/
├── Makefile              # Основной файл автоматизации
├── configs/              # Конфигурационные файлы
│   ├── server.hcl       # Основная конфигурация сервера
│   ├── listener.hcl     # Конфигурация listener'а
│   ├── raft.hcl         # Конфигурация Raft хранилища
│   ├── telemetry.hcl    # Конфигурация телеметрии
│   └── logs.hcl         # Конфигурация логирования
├── policies/            # Политики доступа
│   ├── admin.hcl       # Политика администратора
│   └── developer.hcl   # Политика разработчика
├── scripts/            # Вспомогательные скрипты
│   ├── create-ssl.sh   # Создание SSL сертификатов
│   ├── start-vault.sh  # Запуск сервера Vault
│   ├── unseal.sh       # Распечатывание Vault
│   └── write_users.sh  # Создание пользователей
└── logs/               # Директория для логов
    └── audit.log       # Файл аудита
```

🔧 Доступные команды Make

```commandline

Команда	Описание
make help	        Показать справку по всем доступным командам
make create_ssl	        Создать SSL сертификаты для защищенного соединения
make start_vault	Запустить сервер Vault с указанными конфигурациями
make init_vault	        Инициализировать Vault (получить ключи распечатывания и root токен)
make unseal_vault	Распечатать Vault с использованием ключей
make first_login	Войти в Vault с использованием root токена
make enable_auth	Включить метод аутентификации userpass
make enable_secrets	Включить Key-Value secrets engine (версия 2)
make enable_audit	Включить аудит в файл
make write_policies	Записать политики доступа (admin и developer)
make write_users	Создать пользователей и назначить им политики
make setup	        Выполнить полную настройку Vault (все шаги выше)
make	                Алиас для make setup
```

## ⚙️ Конфигурация
### Сетевые настройки
- Адрес сервера: https://127.0.0.1:8200

- Используется TLS/SSL шифрование

- Raft хранилище для высокодоступности

### Безопасность
5 ключей распечатывания, порог 3

- Включен аудит всех операций

- Разделение прав доступа через политики

### Политики доступа
- admin - Полный доступ ко всем операциям

- developer - Ограниченный доступ для работы с секретами

## 🛠️ Ручная настройка (альтернатива)

Если вы предпочитаете выполнять шаги вручную:

### Создание SSL сертификатов:

```commandline
./scripts/create-ssl.sh
```

### Запуск сервера:

```commandline
./scripts/start-vault.sh
```

### Инициализация:

```commandline
export VAULT_ADDR=https://127.0.0.1:8200
vault operator init
```

### Распечатывание:

```commandline
bash
./scripts/unseal.sh
```

### Настройка аутентификации и секретов:

```commandline
vault login <root_token>
vault auth enable userpass
vault secrets enable -path=secrets -version=2 kv
vault audit enable file file_path=./logs/audit.log
```

### Создание политик и пользователей:

```commandline
vault policy write admin ./policies/admin.hcl
vault policy write developer ./policies/developer.hcl
./scripts/write_users.sh
```

## 📝 Важные заметки
### Безопасное хранение ключей
После выполнения make init_vault будут сгенерированы:

- 5 ключей распечатывания - храните в безопасном месте

- 1 root токен - используйте только для начальной настройки

### Перезапуск сервера
После перезапуска сервера Vault потребуется повторное распечатывание:
```commandline
make unseal_vault
```

### Проверка состояния
Для проверки состояния сервера:
```commandline
export VAULT_ADDR=https://127.0.0.1:8200
vault status
```

## 🔒 Безопасность
- Все соединения защищены SSL/TLS

- Root токен используется только для начальной настройки

- Аудит всех операций ведется в ./logs/audit.log

- Политики доступа реализуют принцип минимальных привилегий

## 🐛 Устранение проблем
Ошибки SSL
Если возникают ошибки SSL, пересоздайте сертификаты:

```commandline
make create_ssl
```
## Ошибки подключения
Убедитесь, что сервер запущен:

```commandline
ps aux | grep vault
```