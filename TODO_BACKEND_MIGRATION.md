# TODO Backend Migration (FlutterFlow Taxi)

Дата: 2026-02-16  
Статус: подготовительный план, без удаления текущих интеграций

## Цель

Перевести проект на вашу инфраструктуру (Firebase + ключи карт), чтобы приложение не зависело от чужих аккаунтов и могло стабильно запускаться на локальных эмуляторах macOS.

## Текущее состояние (что уже привязано к чужому аккаунту)

- [ ] Firebase проект `taxi-oiup3y` в:
  - `android/app/google-services.json`
  - `ios/Runner/GoogleService-Info.plist`
  - `lib/backend/firebase/firebase_config.dart`
- [ ] Инициализация Supabase при старте:
  - `lib/main.dart` (`SupaFlow.initialize()`)
  - ключи в `lib/backend/supabase/supabase.dart`
- [ ] Google Maps API key:
  - `android/app/src/main/AndroidManifest.xml`
  - `ios/Runner/AppDelegate.swift`
- [ ] Mapbox token:
  - `lib/client/choose_driver/choose_driver_widget.dart`
  - `lib/admin/live_map_page_admin/live_map_page_admin_widget.dart`
  - `lib/admin/orders_page_admin/orders_page_admin_widget.dart`
- [ ] Firebase Functions scripts с проектом `taxi-oiup3y`:
  - `firebase/functions/package.json`

## Фаза 0. Бэкап и фиксация baseline

- [ ] Создать ветку: `git checkout -b chore/backend-migration`
- [ ] Зафиксировать baseline до миграции (скриншоты основных экранов на эмуляторе).
- [ ] Сохранить копии текущих конфигов:
  - `android/app/google-services.json`
  - `ios/Runner/GoogleService-Info.plist`
  - `lib/backend/firebase/firebase_config.dart`
  - `ios/Runner/AppDelegate.swift`
  - `android/app/src/main/AndroidManifest.xml`

## Фаза 1. Подготовка macOS окружения

- [ ] Установить Homebrew (если не установлен).
- [ ] Установить Flutter SDK (stable), Android Studio, Xcode.
- [ ] Установить Xcode Command Line Tools: `xcode-select --install`
- [ ] Установить CocoaPods: `sudo gem install cocoapods`
- [ ] Установить Firebase CLI: `npm i -g firebase-tools`
- [ ] Проверить окружение: `flutter doctor -v`
- [ ] Принять лицензии Android SDK: `flutter doctor --android-licenses`

## Фаза 2. Локальный запуск до миграции (контрольная точка)

- [ ] В корне проекта: `flutter pub get`
- [ ] iOS pods: `cd ios && pod install && cd ..`
- [ ] Запустить iOS Simulator:
  - `open -a Simulator`
  - `flutter devices`
  - `flutter run -d <ios_device_id>`
- [ ] Запустить Android Emulator:
  - открыть AVD в Android Studio (Device Manager)
  - `flutter devices`
  - `flutter run -d <android_device_id>`
- [ ] Проверить минимум:
  - открытие приложения
  - переходы по основным экранам
  - авторизация (если включена)

## Фаза 3. Создать и подключить свой Firebase проект

- [ ] Создать новый Firebase project в вашей учетке.
- [ ] Создать приложения в Firebase:
  - Android package name: `cmectrans.taxi`
  - iOS bundle id: `cmectrans.taxi`
  - Web app
- [ ] Скачать и заменить:
  - новый `google-services.json` -> `android/app/google-services.json`
  - новый `GoogleService-Info.plist` -> `ios/Runner/GoogleService-Info.plist`
- [ ] Обновить web-конфиг в `lib/backend/firebase/firebase_config.dart`:
  - `apiKey`
  - `authDomain`
  - `projectId`
  - `storageBucket`
  - `messagingSenderId`
  - `appId`
  - `measurementId`
- [ ] Настроить Authentication providers в Firebase Console под ваш сценарий:
  - Email/Password
  - Phone
  - Google
  - Apple
  - GitHub (если реально используется)

## Фаза 4. Firestore/Storage: правила и индексы

- [ ] Логин в CLI: `firebase login`
- [ ] Привязать локальную папку к новому проекту: `firebase use --add`
- [ ] Деплой правил/индексов:
  - `cd firebase`
  - `firebase deploy --only firestore:rules,firestore:indexes,storage`
- [ ] Перепроверить `firebase/firestore.rules`:
  - убрать небезопасные правила вида `allow write: if true;`
  - ограничить доступ по ролям (user/driver/admin)
- [ ] Перепроверить `firebase/storage.rules`:
  - разрешения на загрузку только владельцу файла
  - публичное чтение только где это нужно по ТЗ

## Фаза 5. Functions (если нужны)

- [ ] Проверить, реально ли используется `firebase/functions`.
- [ ] Если используются:
  - обновить project id в `firebase/functions/package.json` (`serve`, `shell`, `logs`)
  - установить зависимости: `cd firebase/functions && npm install`
  - задать secrets/config для внешних сервисов (Stripe, OneSignal и т.д.)
  - задеплоить: `firebase deploy --only functions`
- [ ] Если не используются сейчас:
  - оставить как отдельный этап после запуска core-функционала.

## Фаза 6. Ключи карт и внешние API

- [ ] Заменить Google Maps key в:
  - `android/app/src/main/AndroidManifest.xml`
  - `ios/Runner/AppDelegate.swift`
- [ ] Ограничить ключи в Google Cloud Console:
  - Android key по package + SHA-1/SHA-256
  - iOS key по bundle id
- [ ] Заменить Mapbox token в:
  - `lib/client/choose_driver/choose_driver_widget.dart`
  - `lib/admin/live_map_page_admin/live_map_page_admin_widget.dart`
  - `lib/admin/orders_page_admin/orders_page_admin_widget.dart`
- [ ] Проверить, что карта и геопоиск работают на iOS/Android.

## Фаза 7. Smoke-test после переключения

- [ ] Клиентский поток:
  - регистрация/логин
  - создание заказа
  - отображение статусов поездки
- [ ] Водительский поток:
  - логин
  - получение запроса
  - изменение статуса поездки
- [ ] Админский поток:
  - доступ к спискам пользователей/водителей/заказов
- [ ] Медиа:
  - загрузка фото/документов в Storage
- [ ] Аналитика и ошибки:
  - Crashlytics не ломает запуск

## Фаза 8. Supabase (пока НЕ удаляем)

- [ ] Оставить Supabase-код как есть до полной миграции и smoke-test.
- [ ] После успешного перехода на новый Firebase:
  - подтвердить, что Supabase нигде не используется в бизнес-логике
  - только затем планово удалить `SupaFlow.initialize()` и зависимости

## Критерии готовности (Definition of Done)

- [ ] Приложение запускается на iOS и Android эмуляторе без чужих ключей.
- [ ] Все Firebase-конфиги указывают на ваш проект.
- [ ] Карты работают на ваших ключах.
- [ ] Правила Firestore/Storage не содержат явно открытых `allow write: if true`.
- [ ] Основные user flows проходят smoke-test.

## Быстрые команды (шпаргалка)

```bash
flutter clean
flutter pub get
cd ios && pod install && cd ..
flutter doctor -v
flutter devices
flutter run -d <device_id>
```

```bash
firebase login
cd firebase
firebase use --add
firebase deploy --only firestore:rules,firestore:indexes,storage
```

