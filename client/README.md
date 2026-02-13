# TransitTrack Client — Application Mobile Flutter

Application mobile de suivi de colis pour la plateforme **TransitTrack**.
Permet aux utilisateurs de suivre leurs expéditions en temps réel, scanner des QR codes, et recevoir des notifications push.

---

## Table des matières

1. [Prérequis](#prérequis)
2. [Installation](#installation)
3. [Configuration](#configuration)
4. [Compilation et exécution](#compilation-et-exécution)
5. [Architecture](#architecture)
6. [Structure du projet](#structure-du-projet)
7. [Tests](#tests)
8. [Analyse statique](#analyse-statique)
9. [Dépendances principales](#dépendances-principales)

---

## Prérequis

| Outil          | Version minimale | Vérification             |
| -------------- | ---------------- | ------------------------ |
| Flutter SDK    | 3.2.0+           | `flutter --version`      |
| Dart SDK       | 3.2.0+           | `dart --version`         |
| Android Studio | 2023.1+          | Avec SDK Android 34+     |
| Xcode          | 15.0+            | macOS uniquement (iOS)   |
| CocoaPods      | 1.14+            | `pod --version` (iOS)    |

```bash
# Vérifier que l'environnement est prêt
flutter doctor
```

---

## Installation

```bash
# Cloner le dépôt (si ce n'est pas déjà fait)
git clone <repo-url>
cd TransitTrack/client

# Installer les dépendances Flutter
flutter pub get
```

### Configuration Firebase (optionnel pour le dev local)

Pour les notifications push, placez les fichiers de configuration Firebase :

- **Android** : `android/app/google-services.json`
- **iOS** : `ios/Runner/GoogleService-Info.plist`

> Sans ces fichiers, l'application fonctionne normalement mais les notifications push sont désactivées.

---

## Configuration

### Variables d'environnement

L'URL de l'API est configurable via `--dart-define` :

| Variable       | Défaut                    | Description                |
| -------------- | ------------------------- | -------------------------- |
| `API_BASE_URL` | `http://localhost:3333`   | URL de base de l'API       |

```bash
# Exemple avec une API distante
flutter run --dart-define=API_BASE_URL=https://api.transittrack.com
```

### Émulateur Android

Pour l'émulateur Android, utilisez `10.0.2.2` au lieu de `localhost` :

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3333
```

---

## Compilation et exécution

### Android

```bash
# Mode debug (émulateur ou appareil connecté)
flutter run

# Build APK release
flutter build apk --release --dart-define=API_BASE_URL=https://api.transittrack.com

# Build App Bundle (Google Play)
flutter build appbundle --release --dart-define=API_BASE_URL=https://api.transittrack.com
```

L'APK se trouve dans `build/app/outputs/flutter-apk/app-release.apk`.
L'AAB se trouve dans `build/app/outputs/bundle/release/app-release.aab`.

### iOS

```bash
# Installer les pods (première fois ou après ajout de dépendances)
cd ios && pod install && cd ..

# Mode debug (simulateur ou appareil connecté)
flutter run

# Build IPA release
flutter build ipa --release --dart-define=API_BASE_URL=https://api.transittrack.com
```

> **Note iOS** : Vous devez configurer un Apple Developer Account et un provisioning profile dans Xcode pour les builds release et le déploiement sur appareil physique.

Pour ouvrir dans Xcode :
```bash
open ios/Runner.xcworkspace
```

---

## Architecture

L'application suit le pattern **MVVM** (Model-View-ViewModel) avec **Riverpod** pour la gestion d'état :

```
┌─────────────────────────────────────────────┐
│                   View                       │
│         (screens/ + widgets/)                │
│  Observe les ViewModels via ref.watch()      │
├─────────────────────────────────────────────┤
│                ViewModel                     │
│            (viewmodels/)                     │
│  Providers Riverpod exposant l'état          │
│  et les actions aux Views                    │
├─────────────────────────────────────────────┤
│                 Model                        │
│         (models/ + services/)                │
│  Modèles de données + Services d'accès       │
│  aux APIs et au stockage local               │
└─────────────────────────────────────────────┘
```

### Flux de données

1. L'utilisateur interagit avec un **Screen** (View)
2. Le Screen observe un **Provider** (ViewModel) via `ref.watch()`
3. Le Provider appelle un **Service** (Model) pour les données
4. Le Service effectue l'appel API via **Dio** et/ou lit le cache **Hive**
5. Le résultat remonte au Screen via le Provider

### Gestion du cache (mode hors-ligne)

Le `TrackingService` implémente un pattern **network-first with cache fallback** :
- En cas de succès réseau → données fraîches + mise en cache Hive
- En cas d'échec réseau → données du cache local (avec indicateur `fromCache`)

---

## Structure du projet

```
lib/
├── main.dart              # Point d'entrée, configuration GoRouter
├── models/                # Modèles de données (sérialisation JSON)
│   ├── package_model.dart
│   ├── tenant_profile_model.dart
│   ├── tracking_event_model.dart
│   └── tracking_result.dart
├── services/              # Services d'accès aux données et APIs
│   ├── api_service.dart          # Configuration Dio (HTTP client)
│   ├── tracking_service.dart     # Suivi de colis, cache, push
│   └── notification_service.dart # FCM + notifications locales
├── viewmodels/            # Providers Riverpod (logique métier)
│   ├── tracking_viewmodel.dart
│   └── notification_viewmodel.dart
├── screens/               # Écrans complets (Views)
│   ├── home_screen.dart
│   ├── track_screen.dart
│   ├── scan_screen.dart
│   ├── onboarding_screen.dart
│   ├── main_screen.dart
│   └── notifications_screen.dart
├── widgets/               # Widgets réutilisables
│   ├── quick_action_card.dart
│   └── recent_shipment_card.dart
└── utils/                 # Utilitaires et constantes
    ├── constants.dart
    └── status_helpers.dart

test/
├── models/                # Tests unitaires des modèles
│   ├── package_model_test.dart
│   ├── tenant_profile_model_test.dart
│   ├── tracking_event_model_test.dart
│   └── tracking_result_test.dart
├── utils/                 # Tests unitaires des utilitaires
│   ├── status_helpers_test.dart
│   └── constants_test.dart
└── widgets/               # Tests de widgets
    ├── quick_action_card_test.dart
    └── recent_shipment_card_test.dart
```

---

## Tests

### Exécuter tous les tests

```bash
flutter test
```

### Exécuter avec couverture

```bash
flutter test --coverage
# Le rapport est généré dans coverage/lcov.info

# Visualiser le rapport HTML (nécessite lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Tests inclus

| Catégorie  | Fichiers testés                                    | Couverture cible |
| ---------- | -------------------------------------------------- | ---------------- |
| Models     | PackageModel, TenantProfileModel, TrackingEventModel, TrackingResult | 100%             |
| Utils      | statusIcon, statusColor, statusLabel, notificationIcon, constants    | 100%             |
| Widgets    | QuickActionCard, RecentShipmentCard                | 100%             |

---

## Analyse statique

```bash
# Lancer l'analyse statique
flutter analyze

# Formater le code
dart format lib/ test/
```

L'analyse utilise les règles strictes définies dans `analysis_options.yaml` :
- `prefer_single_quotes`
- `prefer_const_constructors`
- `avoid_print`
- `require_trailing_commas`
- `prefer_final_locals`

---

## Dépendances principales

| Package                      | Usage                                  |
| ---------------------------- | -------------------------------------- |
| `flutter_riverpod`           | Gestion d'état (MVVM ViewModels)       |
| `dio`                        | Client HTTP pour l'API                 |
| `go_router`                  | Navigation déclarative                 |
| `hive` / `hive_flutter`      | Stockage local (cache, préférences)    |
| `mobile_scanner`             | Scan QR Code via caméra                |
| `firebase_core`              | SDK Firebase                           |
| `firebase_messaging`         | Notifications push (FCM)               |
| `cloud_firestore`            | Notifications temps réel               |
| `flutter_local_notifications`| Notifications locales (foreground)     |
| `intl`                       | Formatage dates et nombres             |
| `url_launcher`               | Ouverture liens externes               |

### Dépendances de développement

| Package          | Usage                        |
| ---------------- | ---------------------------- |
| `flutter_test`   | Framework de tests Flutter   |
| `flutter_lints`  | Règles d'analyse statique    |
| `mockito`        | Mocking pour tests unitaires |
| `build_runner`   | Génération de code           |
