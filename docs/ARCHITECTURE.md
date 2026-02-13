# Architecture (mapping PRD → TransitTrack)

## Objectif

Ce document mappe les concepts du PRD TrackMyParcel vers l’implémentation actuelle du repo (API AdonisJS + Web Nuxt + Client Flutter).

## Multi-tenant

- PRD `shipping_companies` ↔ Repo `tenants`
- Isolation: master DB + bases dédiées par tenant (tenant DBs)
  - Master DB: `tenants`, `billing_*`, `package_routes`, `stripe_webhook_events`
  - Tenant DB: `tenants`, `users`, `packages`, `tracking_events`, `shipping_rates`, `package_subscriptions`, `tenant_audit_logs`
- Résolution du tenant:
  - Sous-domaine `${slug}.${BASE_DOMAIN}` ou header `x-tenant-slug`
  - Domaine custom via `tenants.custom_domain`
- Routage global tracking:
  - `GET /api/public/packages/:trackingNumber` → lookup master `package_routes` → connexion dynamique à la tenant DB → lecture des `packages`/`tracking_events`

## Colis / statuts

- PRD `parcels` ↔ Repo `packages`
- PRD `parcel_status` ↔ Repo `ShipmentStatus` (`CREATED`, `IN_TRANSIT`, `ARRIVED`, `DELIVERED`, `CANCELLED`)
- Timeline PRD (5 étapes) ↔ Repo `tracking_events` (événements datés)

## Lots / batches

- PRD `batches` + `batch_parcels` ↔ Repo `shipments` (un shipment regroupe des packages)
- Règle métier équivalente: changement de statut d’un shipment propage le statut à ses packages.

## Auth & rôles

- PRD Supabase Auth ↔ Repo Auth Adonis (users + JWT admin)
- PRD `profiles`/`user_roles` ↔ Repo `users` (tenant + role `ADMIN`/`STAFF`)
- JWT admin est scellé avec `tenantId` + `tenantSlug` et validé côté tenant DB.

## Public tracking

- PRD tracking public global par `tracking_number_china` ↔ Repo endpoint global `GET /api/public/packages/:trackingNumber` (sans contexte tenant préalable)

## Notifications & facturation

- Notifications: subscriptions par colis dans tenant DB (`package_subscriptions`)
  - `EMAIL` via SMTP (provider nodemailer)
  - `PUSH` (stockage token) prêt pour intégration FCM server-side
- Facturation: Stripe Subscriptions côté API + UI dans le portail admin web (ajouté dans ce repo).
