## Constat (état du repo)
- Le PRD est déjà présent dans [PRD_TrackMyParcel.md](file:///Users/banelsems/workspaces/TransitTrack/docs/PRD_TrackMyParcel.md).
- Le projet existant n’est pas sur React/Supabase : il tourne sur **AdonisJS + Postgres** côté API et **Nuxt 3** côté web, avec un client **Flutter**. Donc “ajouter notifications + facturation” doit être conçu pour ce stack (ou bien déclencher une refonte vers Supabase, plus coûteuse).

## Objectifs du changement
- Avoir une doc PRD “source de vérité” dans `docs/` incluant aussi le blueprint ultra-détaillé.
- Ajouter un mécanisme de **notifications clients** (opt-in) lié aux mises à jour de statut/événements de tracking.
- Ajouter une **facturation SaaS** (abonnements par tenant) et appliquer les restrictions si non payé/suspendu.
- (Bonus demandé) Préparer un **Prompt #11** “Paiements / Marquer colis payé”.

## 1) Documentation (PRD)
- Mettre à jour `docs/PRD_TrackMyParcel.md` pour inclure, en annexe, la section “Blueprint Technique Complet” (Étapes 1–10) afin que tout soit au même endroit.
- Ajouter un index minimal dans le README vers : PRD + Architecture + futures docs (API, multitenancy).

## 2) Notifications clients
### Modèle de données
- Ajouter une table `package_subscriptions` (ou `customer_notifications`) :
  - `id`, `package_id`, `tenant_id` (dérivé), `channel` (email/sms/whatsapp), `destination`, `language`, `active`, `last_event_id_notified`, `created_at`, `updated_at`.
- Ajouter une table `notification_deliveries` (log/audit) : `subscription_id`, `event_id`, `provider`, `status`, `error`, `sent_at`.

### API
- Endpoints publics :
  - `POST /api/public/packages/:trackingNumber/subscribe` (crée/active une souscription)
  - `POST /api/public/packages/:trackingNumber/unsubscribe` (désactive via token signé)
- Hook d’envoi : lorsqu’un **TrackingEvent** est créé (ou lorsqu’un statut package change), déclencher la diffusion vers les souscriptions actives.

### Livraison (providers)
- Implémenter une abstraction `NotificationProvider`.
- Implémentation initiale recommandée : **Email** (simple et universel). Option 2 : **SMS/WhatsApp** via Twilio/Meta (ajoutable ensuite sans changer la logique métier).
- Prévoir un envoi asynchrone :
  - Option A : job queue (Redis) + worker (recommandé)
  - Option B : envoi synchrone (MVP) avec garde-fous timeouts.

### UI Web/Flutter
- Web `track` : bloc “Recevoir des notifications” (email/téléphone) + confirmation + état (abonné/désabonné).
- Flutter : même capacité sur l’écran de suivi (optionnel si priorité web).

### Tests
- Tests unitaires : création souscription, idempotence, non-duplication sur `last_event_id_notified`.
- Tests d’intégration : création d’événement ⇒ création d’un log de delivery.

## 3) Facturation (SaaS multi-tenant)
### Modèle de données
- Ajouter :
  - `billing_customers` (tenant ↔ provider customer id)
  - `billing_subscriptions` (status, plan, current_period_end, provider ids)
  - éventuellement `billing_events` (audit webhook)
- Étendre `tenants` avec `suspended` / `billing_status` (ou calculé depuis subscription).

### Provider & flux
- Recommandation : **Stripe Billing** (abonnements + portail client).
- API :
  - Créer checkout session (par tenant)
  - Endpoint webhook Stripe (signature vérifiée)
  - Portail client (billing portal) pour gérer carte/annulation

### Enforcement (gating)
- Middleware sur routes “agent/admin tenant” : si tenant suspendu ou abonnement inactif ⇒ réponses 402/403 + message UI.

### UI Web
- Ajouter une page “Facturation” dans l’admin tenant : plan courant, renouvellement, factures, bouton “Gérer mon abonnement”.

### Tests
- Tests signature webhook, mapping events ⇒ DB.

## 4) Prompt #11 (Paiements colis)
- Étendre le modèle “colis” (dans ce repo : `packages`) avec :
  - `payment_status` (unpaid/partial/paid/refunded), `amount_due`, `amount_paid`, `paid_at`, `payment_method`, `receipt_ref`.
- API : endpoints agent pour marquer payé / partiel / remboursement.
- UI : action “Marquer payé” + filtre “Payé/Non payé”.
- Notifications : optionnellement notifier le client lors du passage à `paid`.

## 5) Livraison incrémentale (ordre recommandé)
- D’abord doc PRD + modèles DB.
- Puis notifications (email) avec logs.
- Puis facturation Stripe + gating.
- Puis Prompt #11 et écran/endpoint paiement colis.

Si tu valides ce plan, j’enchaîne avec les modifications de code et les migrations correspondantes.