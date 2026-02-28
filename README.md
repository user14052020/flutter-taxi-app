# Taxi

FlutterFlow-проект такси с демо-авторизацией по ролям (`admin`, `driver`, `client`) через `env` (`--dart-define`).

## Демо-аккаунты через env

В проект добавлены 3 роли для демонстрации:

- `admin` -> вход на `LoginAdmin`
- `driver` -> вход на `LoginDriver`
- `client` -> вход на `Login`

Переменные окружения:

- `DEMO_AUTH_ENABLED`
- `DEMO_ADMIN_EMAIL`
- `DEMO_ADMIN_PASSWORD`
- `DEMO_DRIVER_EMAIL`
- `DEMO_DRIVER_PASSWORD`
- `DEMO_CLIENT_EMAIL`
- `DEMO_CLIENT_PASSWORD`
- `DEMO_MAPBOX_PUBLIC_TOKEN`

Шаблон: `env/demo_auth.example.json`.

## Как запустить с env (рекомендуется)

1. Скопируйте шаблон:

```bash
cp env/demo_auth.example.json env/demo_auth.local.json
```

2. Поменяйте значения в `env/demo_auth.local.json` на свои тестовые логины/пароли.
3. Установите зависимости и запустите:

```bash
flutter pub get
flutter run -d <DEVICE_ID> --dart-define-from-file=env/demo_auth.local.json
```

Пример для iOS-симулятора:

```bash
flutter run -d "iPhone 15 Pro" --dart-define-from-file=env/demo_auth.local.json
```

## Альтернатива без файла

Можно передать переменные напрямую:

```bash
flutter run -d <DEVICE_ID> \
  --dart-define=DEMO_AUTH_ENABLED=true \
  --dart-define=DEMO_ADMIN_EMAIL=admin@demo.local \
  --dart-define=DEMO_ADMIN_PASSWORD=admin_demo_123 \
  --dart-define=DEMO_DRIVER_EMAIL=driver@demo.local \
  --dart-define=DEMO_DRIVER_PASSWORD=driver_demo_123 \
  --dart-define=DEMO_CLIENT_EMAIL=client@demo.local \
  --dart-define=DEMO_CLIENT_PASSWORD=client_demo_123 \
  --dart-define=DEMO_MAPBOX_PUBLIC_TOKEN=YOUR_MAPBOX_PUBLIC_TOKEN
```

## Поведение авторизации

- `Login` (основной экран входа) сначала проверяет все демо-пары из env:
  - `DEMO_ADMIN_*` -> вход как `admin` и переход в админский раздел;
  - `DEMO_DRIVER_*` -> вход как `driver` и переход в раздел водителя;
  - `DEMO_CLIENT_*` -> вход как `client` и переход в клиентский раздел.
- Если введенные email/password не совпали ни с одной демо-парой, используется текущая Firebase авторизация (email/password).
- `LoginAdmin` и `LoginDriver` тоже распознают демо-пары всех ролей и переводят в соответствующий раздел (без Firebase fallback).
- При выходе (`Logout`) очищается роль в `FFAppState` и выполняется `Firebase signOut`.

## Права доступа

- Драйверские экраны защищены ролью `driver`.
- Админские экраны защищены ролью `admin`.
- При попытке зайти в чужой раздел выполняется редирект в раздел текущей роли (или на `Login`, если роли нет).
