## Constat actuel (dans ce repo)
- L’API Adonis utilise aujourd’hui **une seule base Postgres** et isole les données via une colonne `tenant_id` (ex: `packages.tenant_id`, `tracking_events.tenant_id`). Voir [database.ts](file:///Users/banelsems/workspaces/TransitTrack/api/config/database.ts) et les modèles comme [package.ts](file:///Users/banelsems/workspaces/TransitTrack/api/app/models/package.ts).
- La résolution du transitaire (tenant) se fait via **sous-domaine / paramètre / header** (`x-tenant-slug`) dans [tenant_resolver_middleware.ts](file:///Users/banelsems/workspaces/TransitTrack/api/app/middleware/tenant_resolver_middleware.ts). 
- Le “routage par tracking number” existe partiellement via un endpoint global (`/api/public/packages/:trackingNumber`) qui bypass la résolution tenant.

Objectif : passer à une architecture **master database + une base dédiée par transitaire**, avec routage intelligent (tracking → tenant DB), cache, sécurité, tests, docs et procédure d’onboarding transitaire.

## 1) Base de données : Master DB + Tenant DB
### 1.1 Master database (centralisée)
Créer un nouveau schéma “master” (ou une DB dédiée `transittrack_master`) contenant :
- `tenants` (registry) : `id`, `name`, `slug`, `custom_domain`, `status` (ACTIVE/SUSPENDED), `db_host`, `db_port`, `db_name`, `db_user`, `db_password_encrypted`, `db_ssl`, `created_at`, `updated_at`.
- `tenant_audit_logs` : logs d’administration (création/rotation secrets, suspensions).
- `package_routes` (table de mapping) : `tracking_number` (PK), `tenant_id`, `updated_at`.
- (optionnel) `shared_*` : données communes partagées (ex: plans/pricing, feature flags, catalogue de pays, etc.).

Principes :
- La master DB ne contient **pas** les colis/événements de suivi.
- Les secrets de connexion tenant DB sont **chiffrés** (KMS/ENV master key) et jamais loggés.

### 1.2 Une base dédiée par transitaire
Pour chaque transitaire (ex: demo, cargo, air) :
- DB dédiée `transittrack_tenant_<slug>` (ou un `db_name` configuré).
- Schéma identique : `users`, `shipments`, `packages`, `tracking_events`, `shipping_rates`, `billing_*`, `notifications_*` (selon ce repo), avec indexation et contraintes.
- Isolation totale : aucune jointure cross-tenant, aucune table partagée entre transitaires.

### 1.3 Migration et scripts
- Ajouter migrations master (`database/migrations_master/*`) pour `tenants`, `package_routes`, etc.
- Ajouter migrations tenant (`database/migrations_tenant/*`) pour tables business.
- Ajouter un script de provisioning pour :
  - créer la DB
  - exécuter les migrations tenant
  - créer l’admin du tenant
  - insérer le tenant dans master

## 2) Routage intelligent par numéro de colis
### 2.1 Service de routage
Créer un service `TrackingRouterService` côté API qui :
1) Cherche le tenant propriétaire via `package_routes` dans la master DB.
2) Utilise Redis pour cache : clé `route:{trackingNumber} -> {tenantId, tenantSlug, dbName}`.
3) Ouvre une connexion “tenant DB” dynamique et exécute la requête package + events.

### 2.2 Gestion d’erreurs
- Tracking introuvable : 404 (sans fuite d’info).
- Tenant suspendu : 403 + message neutre.
- Route présente mais tenant DB down : 503 + circuit breaker.

### 2.3 Maintien du mapping `package_routes`
À chaque création/modification de colis (tracking_number) dans une tenant DB :
- Upsert synchronisé dans master (`package_routes`).
- En cas d’échec : écrire dans une table `outbox_events` (tenant DB) + worker de retry (pattern Outbox) pour garantir la cohérence.

## 3) API Adonis : gestion multi-connexions (Lucid)
### 3.1 Connexions
- Configurer **2 types de connexions** :
  - `master` (fixe, via env)
  - `tenant` (dynamique, résolue à la volée par tenant)

### 3.2 Gestion dynamique des connexions tenant
Créer un `TenantConnectionManager` qui :
- Charge `tenant` depuis master
- Déchiffre les credentials DB
- Enregistre (ou réutilise) une connexion Lucid par tenant (pool)
- Expose `ctx.dbTenant` / `ctx.tenantConnectionName`

### 3.3 Middlewares
- `tenant_resolver_middleware` reste pour les routes à base de sous-domaine.
- Ajouter `tenant_db_middleware` :
  - résout la connexion tenant DB
  - attache un handle dans `ctx`
- Adapter `admin_jwt_middleware` pour valider tenant *et* utiliser la tenant DB pour charger l’utilisateur.

## 4) Dashboard transitaire (Web Nuxt)
### 4.1 URLs
- Maintenir `transitaireA.nomapp.com` (sous-domaine) pour la partie transitaire.
- Conserver un espace SaaS `/platform/*` distinct (déjà amorcé côté web) pour marketing/pricing.

### 4.2 Fonctionnalités dashboard (par tenant)
Implémenter (API + UI) :
- Stats temps réel : colis par statut, poids total estimé, volume estimé, temps moyen.
- Rapports : par colis, par expédition, par destination.
- Module financier : reste à charge, payé, impayé, remboursements, exports.
- Exports : PDF/Excel (API génère, UI télécharge).
- Filtres avancés : date, destination, type cargo (AIR/SEA), statut, paiement.

Côté API : endpoints `GET /admin/dashboard`, `GET /admin/reports`, `GET /admin/exports/*` tenant-scopés.

## 5) Application mobile (Flutter)
### 5.1 Routage automatique
- Mobile envoie seulement `trackingNumber` à un endpoint global.
- L’API route via master → tenant DB → renvoie la réponse unifiée.

### 5.2 UX mobile distincte
- Navigation mobile via tab bar + bottom sheets.
- Onboarding guidé (tutoriel interactif) et écrans de démo animés.
- Scan QR / saisie tracking, historique local, pages “détails colis” optimisées tactile.

### 5.3 Offline + sync
- Stockage local (SQLite/Isar) : derniers colis suivis + derniers events.
- Stratégie sync :
  - pull périodique (background)
  - refresh manuel
  - conflit géré côté serveur (events append-only)

### 5.4 Push notifications
- Service de notifications push (FCM) :
  - enregistrement device token
  - abonnement à un tracking
  - notification déclenchée sur création `tracking_events` (worker)

## 6) Sécurité & performance
### 6.1 Sécurité
- JWT par transitaire (issuer/audience tenant, rotation keys).
- Chiffrement : secrets DB tenant chiffrés au repos dans master.
- Audit logs : toutes opérations admin (création colis, paiement, exports).
- Rate limiting : global + par tenant + par IP (API). 

### 6.2 Performance
- Index : `packages(tracking_number)`, `tracking_events(package_id, occurred_at)` + `package_routes(tracking_number)`.
- Redis cache : route tracking, profils tenant, stats agrégées.
- Partitionnement `tracking_events` (tenant DB) : par mois (range sur `occurred_at`).
- CDN : assets web + exports statiques (si applicable).

## 7) Tests (unitaires, intégration, charge, sécurité)
- Unit tests : `TrackingRouterService`, cache hit/miss, erreurs.
- Integration tests : master+tenant DB (docker compose) + seed multi-tenant.
- Load tests : k6 (10k req simultanées) sur endpoint tracking global + dashboard stats.
- Security tests : tests d’injection / validation, vérification isolation, rate limit.

## 8) Documentation & guides
Ajouter un dossier `docs/` :
- Architecture (diagrammes, flux de routage, composants).
- Procédure “nouveau transitaire” (provision DB + DNS + seed + accès admin).
- API docs (OpenAPI) + exemples curl.
- Guide admin système (monitoring, rotation clés, restauration DB par tenant).

## 9) Démo fonctionnelle (≥3 transitaires)
- Script `provision_demo_tenants` qui crée 3 tenant DB (demo/cargo/air), applique migrations tenant, seed données et alimente `package_routes` dans master.
- Vérification :
  - tracking global route correctement vers chaque tenant DB
  - dashboard admin sur `demo.*`, `cargo.*`, `air.*`
  - mobile : scan/saisie -> route -> affichage.

---

Si vous validez ce plan, j’implémente ensuite dans ce repo : migrations master/tenant, services de connexion dynamique, routage tracking avec Redis, endpoints dashboard + exports, offline/push côté Flutter, plus docker-compose + tests + docs.