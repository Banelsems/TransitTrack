## Livrables demandés (texte, sans exécution)
- Fournir le schéma SQL PostgreSQL (tables + enums + indexes) conforme aux modules 1–4.
- Définir la structure du middleware AdonisJS v6 de résolution tenant par sous-domaine, avec injection `ctx.tenant` et redirection landing si absent.
- Lister les endpoints REST minimaux pour le profil public, la grille tarifaire et la recherche tracking.

## Implémentation backend (AdonisJS v6, DDD)
- Créer des migrations correspondant au schéma SQL (tenants, users, shipping_rates, shipments, packages, tracking_events + enums).
- Ajouter les modèles Lucid et relations (Tenant->Users/Rates/Shipments/Packages ; Shipment->Packages ; Package->TrackingEvents).
- Implémenter `TenantResolverMiddleware` + helper d’extraction du slug depuis `Host`, et typage TypeScript pour `ctx.tenant`.
- Créer les contrôleurs REST :
  - Public : lecture profil + tarifs + tracking (recherche par tracking_number, renvoi timeline).
  - Admin : CRUD tarifs, avec authent JWT et scoping strict par tenant.
- Implémenter la règle métier “changement statut Shipment -> propagation Packages” via un service de domaine (et non un trigger DB) + tests.

## Implémentation frontend (Nuxt 3, SSR, Tailwind)
- Mettre en place `layouts/public.vue` et `layouts/admin.vue`.
- Créer Pinia `useTenantStore` et un composable SSR (`useAsyncData`) pour charger le tenant (via endpoint public) selon sous-domaine.
- Développer les composants : `AddressCard.vue` (Clipboard + Toast), `RateTable.vue`, `TrackingTimeline.vue`.
- Ajouter une page `/track` (publique) avec formulaire tracking_number et affichage timeline.

## QR code & partage
- Choisir la génération côté front (Vue) ou côté API (Node) selon besoin de téléchargement.
- Ajouter un endpoint ou une route front “Télécharger QR (PNG)” qui encode l’URL `https://{slug}.transittrack.com`.

## Sécurité & qualité
- Appliquer une stratégie de scoping tenant :
  - Public: `/api/public/:slug/*` sans auth, mais vérification `:slug` == `ctx.tenant.slug`.
  - Admin: `/api/admin/*` avec JWT + vérification `user.tenantId` == `ctx.tenant.id`.
- Ajouter validations (Vine) et indexes additionnels utiles (tenant_id, shipment_id, package_id).
- Ajouter tests (unitaire service statut, intégration endpoints public/admin).
