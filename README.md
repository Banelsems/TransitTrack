<div align="center">

# 🚚 TransitTrack

**Plateforme SaaS multi-tenant de suivi de colis pour transitaires**

Gérez vos expéditions, suivez vos colis en temps réel, facturez vos clients et développez votre activité de transit — le tout depuis une seule plateforme.

[![AdonisJS](https://img.shields.io/badge/API-AdonisJS%206-5A45FF?logo=adonisjs&logoColor=white)](https://adonisjs.com)
[![Nuxt](https://img.shields.io/badge/Web-Nuxt%203-00DC82?logo=nuxt.js&logoColor=white)](https://nuxt.com)
[![Flutter](https://img.shields.io/badge/Mobile-Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![PostgreSQL](https://img.shields.io/badge/DB-PostgreSQL%2016-4169E1?logo=postgresql&logoColor=white)](https://postgresql.org)
[![Redis](https://img.shields.io/badge/Cache-Redis%207-DC382D?logo=redis&logoColor=white)](https://redis.io)
[![Docker](https://img.shields.io/badge/Deploy-Docker-2496ED?logo=docker&logoColor=white)](https://docker.com)

</div>

---

## 📋 Contexte

TransitTrack répond à un besoin concret du secteur du transit international : les transitaires (expéditeurs de marchandises entre la Chine et l'Afrique) gèrent encore souvent leurs colis via des tableurs Excel, des groupes WhatsApp et des appels téléphoniques. Cela entraîne des pertes de colis, des litiges de paiement et une mauvaise expérience client.

TransitTrack est une **plateforme SaaS multi-tenant** qui permet à chaque transitaire d'avoir son propre espace de gestion avec :
- Un **portail client** personnalisé (logo, couleurs, domaine) pour le suivi de colis
- Un **tableau de bord admin** complet pour gérer les expéditions, paiements et rapports
- Une **app mobile** pour les clients finaux (scan QR, notifications push)
- Un **système de facturation** avec plans tarifaires et paiements en ligne

---

## ✨ Fonctionnalités

### Suivi de colis
- Tracking en temps réel avec timeline d'événements
- Recherche par numéro de tracking (web + mobile + QR code)
- Notifications automatiques par email, WhatsApp et push (FCM)
- Abonnement aux mises à jour par email pour les destinataires
- Pré-remplissage via URL (`/track?tracking=TT-123456`)

### Gestion des expéditions
- Création et suivi de lots (shipments) par type de transport (maritime, aérien, routier)
- Gestion des colis avec statuts (créé → en transit → arrivé → livré)
- Suivi des paiements par colis (montant dû, montant payé, statut)
- Export des rapports en CSV, XLSX et PDF

### Tableau de bord admin
- KPIs en temps réel (poids total, montants, nombre de colis par statut)
- Graphiques : évolution mensuelle des expéditions, répartition par transport
- Liste des colis récents et timeline d'activité
- Alertes et actions rapides

### Système de facturation SaaS
- 4 plans tarifaires : Standard, Pro, Premium, VIP
- Paiements par virement, mobile money ou carte (Stripe)
- Validation manuelle des preuves de paiement par le super admin
- Gestion des méthodes de paiement et fournisseurs personnalisés

### Multi-tenant
- Chaque transitaire a son propre sous-domaine (`cargo.transittrack.com`)
- Personnalisation : logo, couleur de marque, adresses, horaires
- Isolation des données par tenant
- Mode démo avec données pré-remplies

### Témoignages & Social proof
- Page publique de témoignages avec filtres et tri
- Soumission de témoignages par les clients
- Modération, mise en avant et réponses par le super admin
- Réactions (likes) sur les témoignages

### Thème clair/sombre
- Système de design tokens CSS complet (couleurs, surfaces, bordures)
- Basculement clair/sombre via `@nuxtjs/color-mode`
- Tous les composants respectent les tokens (pas de couleurs hardcodées)

---

## 🏗️ Architecture

```
TransitTrack/
├── api/                    # Backend — AdonisJS 6 (TypeScript)
│   ├── app/
│   │   ├── controllers/    # 18 contrôleurs (admin, public, platform)
│   │   ├── models/         # 21 modèles Lucid (ORM)
│   │   ├── services/       # 18 services métier
│   │   ├── middleware/     # 11 middlewares (auth, tenant, billing, rate limit)
│   │   └── validators/     # Validation des requêtes (VineJS)
│   ├── database/
│   │   ├── migrations/     # 28 migrations PostgreSQL
│   │   └── seeders/        # 12 seeders (données de démo)
│   └── start/
│       ├── routes.ts       # Définition de toutes les routes API
│       └── kernel.ts       # Configuration des middlewares
│
├── web/                    # Frontend — Nuxt 3 (Vue 3 + TailwindCSS)
│   ├── pages/              # 18 pages (public, admin, platform)
│   ├── components/         # 83 composants (UI, layout, features)
│   ├── composables/        # 6 composables (auth, API, toast, notifications)
│   ├── layouts/            # 4 layouts (public, admin, saas, default)
│   ├── stores/             # Pinia stores (tenant)
│   └── assets/css/         # Design tokens et styles globaux
│
├── client/                 # App mobile — Flutter (Dart)
│   ├── lib/
│   │   ├── models/         # Modèles de données
│   │   ├── services/       # API, tracking, notifications
│   │   ├── viewmodels/     # Riverpod providers
│   │   ├── screens/        # Écrans (home, track, scan, notifications)
│   │   └── widgets/        # Composants réutilisables
│   └── test/               # 63 tests (modèles, utils, widgets)
│
├── docs/                   # Documentation détaillée
├── docker-compose.yml      # Déploiement Docker (PostgreSQL, Redis, API, Web)
└── .gitignore
```

### Architecture multi-tenant

```
┌─────────────────────────────────────────────────────┐
│                    Requête HTTP                      │
│            cargo.transittrack.com/track              │
└──────────────────────┬──────────────────────────────┘
                       │
              ┌────────▼────────┐
              │ Tenant Resolver │  ← Extrait le slug du sous-domaine
              │   Middleware    │
              └────────┬────────┘
                       │
              ┌────────▼────────┐
              │  Base de données │  ← Résout le tenant + connexion DB
              │   Master (app)  │
              └────────┬────────┘
                       │
              ┌────────▼────────┐
              │  Tenant DB      │  ← Données isolées par transitaire
              │  (par tenant)   │
              └─────────────────┘
```

### Stack technique

| Couche | Technologie | Version |
|--------|-------------|---------|
| **API** | AdonisJS | 6.x |
| **ORM** | Lucid | 21.x |
| **Frontend** | Nuxt 3 + Vue 3 | 3.21 |
| **Styling** | TailwindCSS | 3.x |
| **Composants UI** | shadcn/vue + custom | — |
| **Mobile** | Flutter + Riverpod | 3.x |
| **Base de données** | PostgreSQL | 16 |
| **Cache** | Redis | 7 |
| **Auth** | JWT (custom) | — |
| **Paiements** | Stripe | — |
| **Notifications** | FCM + SMTP | — |
| **Conteneurisation** | Docker Compose | — |

---

## 🚀 Installation

### Prérequis

- **Node.js** ≥ 20
- **PostgreSQL** ≥ 16
- **Redis** ≥ 7
- **Flutter** ≥ 3.x (pour le client mobile)

### 1. Cloner le projet

```bash
git clone https://github.com/Banelsems/TransitTrack.git
cd TransitTrack
```

### 2. Configurer l'API

```bash
cd api
cp .env.example .env
# Éditer .env avec vos valeurs (DB, JWT_SECRET, SMTP, etc.)
npm install
```

### 3. Base de données

```bash
# Créer la base de données PostgreSQL
createdb app

# Exécuter les migrations
node ace migration:fresh

# Remplir avec les données de démo
node ace db:seed
```

### 4. Lancer l'API

```bash
node ace serve --hmr
# → http://localhost:3333
```

### 5. Configurer le frontend

```bash
cd ../web
cp .env.example .env
# Vérifier que NUXT_PUBLIC_API_BASE=http://localhost:3333
npm install
```

### 6. Lancer le frontend

```bash
npx nuxi dev
# → http://localhost:3000
```

### 7. (Optionnel) App mobile

```bash
cd ../client
flutter pub get
flutter run
```

### Avec Docker (production)

```bash
cp .env.docker .env
# Éditer .env avec vos valeurs de production
docker compose up -d
# → API: http://localhost:3333
# → Web: http://localhost:3000
```

---

## 🔑 Comptes de démo

Après le seeding, les comptes suivants sont disponibles :

| Rôle | Email | Mot de passe | Tenant |
|------|-------|-------------|--------|
| **Super Admin** | `superadmin@transittrack.com` | `password` | — (global) |
| **Demo Super Admin** | `demo-superadmin@transittrack.com` | `demo2024` | — (global) |
| **Admin Demo** | `admin@demo.com` | `password` | demo |
| **Admin Cargo** | `admin@cargo.com` | `password` | cargo |
| **Admin Air** | `admin@air.com` | `password` | air |
| **Manager Demo** | `manager@demo.com` | `demo2024` | demo |
| **Client Demo** | `client@demo.com` | `demo2024` | demo |

---

## 📡 API — Endpoints principaux

### Routes publiques (sans auth)

| Méthode | Route | Description |
|---------|-------|-------------|
| `GET` | `/api/public/:slug/profile` | Profil du tenant (nom, logo, couleurs) |
| `GET` | `/api/public/:slug/rates` | Grille tarifaire du tenant |
| `POST` | `/api/public/:slug/track` | Rechercher un colis par tracking |
| `GET` | `/api/public/packages/:tracking` | Tracking global (cross-tenant) |
| `GET` | `/api/platform/plans` | Liste des plans tarifaires |
| `GET` | `/api/platform/testimonials` | Témoignages publics |
| `GET` | `/api/demo/tracking-numbers` | Numéros de tracking de démo |
| `GET` | `/api/demo/accounts` | Comptes de démo |

### Routes admin (JWT requis)

| Méthode | Route | Description |
|---------|-------|-------------|
| `GET` | `/api/admin/dashboard/summary` | KPIs, graphiques, activité récente |
| `GET` | `/api/admin/reports/packages` | Rapport détaillé des colis |
| `GET/POST` | `/api/admin/rates` | CRUD grille tarifaire |
| `GET/POST/PUT/DELETE` | `/api/admin/plans` | CRUD plans tarifaires |
| `GET` | `/api/admin/payments` | Liste des paiements plateforme |
| `PUT` | `/api/admin/payments/:id/validate` | Valider un paiement |
| `GET` | `/api/admin/testimonials` | Modération des témoignages |
| `GET` | `/api/admin/exports/packages.csv` | Export CSV |
| `GET` | `/api/admin/exports/packages.xlsx` | Export Excel |
| `GET` | `/api/admin/exports/packages.pdf` | Export PDF |

---

## 🎨 Pages du frontend

### Pages publiques (layout `public`)
- **Accueil** (`/`) — Landing page du tenant avec infos, tarifs, recherche
- **Suivi** (`/track`) — Recherche de colis avec timeline + notifications email

### Pages SaaS (layout `saas`)
- **Landing** (`/platform`) — Présentation de la plateforme
- **Tarifs** (`/platform/pricing`) — Plans avec comparaison, FAQ, CTA
- **Témoignages** (`/platform/testimonials`) — Avis clients avec filtres
- **Démo** (`/platform/demo`) — Tracking de démo + comptes de test

### Pages admin (layout `admin`)
- **Dashboard** (`/admin`) — KPIs, graphiques, activité, alertes
- **Rapports** (`/admin/reports`) — Tableau filtrable des colis
- **Tarifs** (`/admin/rates`) — Gestion de la grille tarifaire
- **QR Code** (`/admin/qr`) — Génération de QR codes
- **Facturation** (`/admin/billing`) — Abonnement Stripe
- **Paiements** (`/admin/payments`) — Paiements des colis
- **Souscriptions** (`/admin/platform-payments`) — Paiements plateforme
- **Témoignages** (`/admin/platform-testimonials`) — Modération
- **Config paiements** (`/admin/payment-config`) — Méthodes de paiement
- **Gestion plans** (`/admin/plans`) — CRUD des plans tarifaires

---

## 📱 App mobile (Flutter)

Architecture **MVVM** avec **Riverpod** pour la gestion d'état.

### Écrans
- **Home** — Actions rapides + expéditions récentes
- **Track** — Recherche par numéro ou scan QR
- **Scan** — Scanner de QR code (mobile_scanner)
- **Notifications** — Centre de notifications push
- **Onboarding** — Écran d'accueil pour les nouveaux utilisateurs

### Tests
- **63 tests** couvrant modèles, utilitaires et widgets
- `flutter test` — 100% de couverture sur les fichiers testés

---

## 🗄️ Base de données

### Modèles principaux

| Modèle | Description |
|--------|-------------|
| `Tenant` | Transitaire (nom, slug, branding, config) |
| `User` | Utilisateur (admin, staff) lié à un tenant |
| `Shipment` | Lot/expédition (type transport, origine, destination) |
| `Package` | Colis (tracking, poids, montants, statut) |
| `TrackingEvent` | Événement de suivi (titre, lieu, date) |
| `ShippingRate` | Tarif d'expédition (par kg, par type) |
| `Plan` | Plan tarifaire SaaS (prix, limites, features) |
| `Payment` | Paiement plateforme (plan, montant, preuve) |
| `Testimonial` | Témoignage client (note, texte, modération) |
| `PackageSubscription` | Abonnement email aux mises à jour d'un colis |
| `BillingCustomer` | Client Stripe |
| `BillingSubscription` | Abonnement Stripe |

### Seeders (12)

Les seeders créent un environnement de démo complet :
1. **Tenants** — 4 transitaires (demo, cargo, air, suspended)
2. **Users** — Admin + staff par tenant + super admin
3. **Shipping rates** — Grilles tarifaires par tenant
4. **Shipments** — Lots d'expédition avec types de transport
5. **Packages** — Colis avec tracking, poids, montants
6. **Tracking events** — Timeline d'événements par colis
7. **Package subscriptions** — Abonnements email
8. **Plans** — 4 plans (Standard, Pro, Premium, VIP)
9. **Payment methods** — Méthodes de paiement
10. **Testimonials** — Témoignages avec réponses
11. **Demo data** — Utilisateurs de démo supplémentaires

---

## 📚 Documentation

| Document | Description |
|----------|-------------|
| [Architecture](docs/ARCHITECTURE.md) | Architecture technique détaillée |
| [API](docs/API.md) | Documentation complète de l'API |
| [Déploiement](docs/DEPLOYMENT.md) | Guide de mise en production |
| [Admin](docs/ADMIN.md) | Guide d'administration |
| [Démo](docs/DEMO.md) | Guide du mode démo |
| [PRD](docs/PRD_TrackMyParcel.md) | Product Requirements Document |

---

## 🛠️ Scripts utiles

### API

```bash
node ace serve --hmr          # Dev server avec HMR
node ace build                # Build production
node ace migration:fresh      # Reset + re-migrate la DB
node ace db:seed              # Seed les données de démo
node ace migration:status     # Voir l'état des migrations
npx tsc --noEmit              # Typecheck
```

### Web

```bash
npx nuxi dev                 # Dev server (port 3000)
npx nuxi build               # Build production
npx nuxi typecheck           # Typecheck
npx nuxi generate            # Génération statique
```

### Mobile

```bash
flutter run                   # Lancer sur device/émulateur
flutter test                  # Lancer les tests
flutter analyze               # Analyse statique
flutter build apk             # Build APK Android
flutter build ios             # Build iOS
```

---

## 📄 Licence

Ce projet est sous licence privée. Tous droits réservés.

---

<div align="center">

**Développé avec ❤️ pour les transitaires**

[Voir la démo](https://github.com/Banelsems/TransitTrack) · [Documentation](docs/) · [Signaler un bug](https://github.com/Banelsems/TransitTrack/issues)

</div>
