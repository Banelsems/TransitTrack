## Constat (repo vs PRD)
- Le repo actuel est déjà structuré autour de AdonisJS (API) + Nuxt (Web) + Flutter (Client). Le PRD décrit React/Vite + Supabase.
- Proposition par défaut: conserver la stack actuelle et implémenter 100% des exigences fonctionnelles du PRD dans cette architecture (équivalents techniques), tout en sauvegardant le PRD tel quel dans le projet.

## 1) Sauvegarder le PRD dans le projet
- Ajouter un dossier docs/ et y créer un fichier PRD (markdown) contenant le texte fourni, sans modification.
- Ajouter un court fichier docs/ARCHITECTURE.md qui mappe les concepts PRD (shipping_companies/parcels/batches) aux modèles existants (tenants/packages/shipments) et note les écarts à combler.
- Mettre à jour le README pour pointer vers docs/PRD_TrackMyParcel.md.

## 2) Notifications clients (Push + deep link)
### Backend (Adonis)
- Modèle DB:
  - Table device_tokens: id, token, platform, locale, last_seen_at.
  - Table package_subscriptions: tenant_id, package_id, device_token_id, last_notified_status, created_at.
- API publique:
  - POST /api/public/packages/:trackingNumber/subscribe: enregistre token + associe au package (ou crée une subscription pending si package inconnu).
  - DELETE /api/public/packages/:trackingNumber/unsubscribe.
- Déclencheur métier:
  - Centraliser la mise à jour de statut via le service existant de propagation (Shipment→Packages) et un équivalent pour Package.
  - Sur changement de statut (détection “avant/après”), envoyer une notification aux tokens abonnés.
- Envoi FCM:
  - Ajouter un module NotificationService utilisant Firebase Admin SDK (HTTP v1 ou admin SDK), secrets via env (jamais loggés).
  - Prévoir un mode “best-effort” (pas de queue au départ), puis option d’ajouter une queue/scheduler si charge.

### Mobile (Flutter)
- Ajouter l’initialisation Firebase (FlutterFire) + config par plateforme (google-services.json / GoogleService-Info.plist / firebase_options.dart).
- Implémenter:
  - Permission notifications (Android 13+), récupération du token FCM.
  - Handlers: onMessage (foreground) + onBackgroundMessage + tap notification.
  - Affichage via flutter_local_notifications quand l’app est au premier plan.
  - Deep link interne: ouvrir /track/:id à partir du payload (trackingNumber).
- UI:
  - Sur l’écran Track: bouton “Activer notifications” qui appelle l’endpoint subscribe.
  - Option: activer auto-subscribe pour les favoris (“Mes colis”).

## 3) Facturation (SaaS multi-tenant)
### Choix technique
- Utiliser Stripe Subscriptions (standard SaaS) côté Adonis, plutôt que Supabase billing.

### Backend (Adonis)
- Modèle DB:
  - Champs billing dans tenants: stripe_customer_id, stripe_subscription_id, plan, billing_status, current_period_end.
  - Table billing_events (audit) pour stocker les webhooks importants.
- Endpoints:
  - POST /api/admin/billing/checkout-session (création session Stripe).
  - POST /api/admin/billing/portal-session (Stripe customer portal).
  - POST /api/webhooks/stripe (signature vérifiée) pour synchroniser l’état d’abonnement.
- Gating produit:
  - Middleware/guards: bloquer certaines routes/features si tenant suspendu ou plan invalide.
  - Limites optionnelles (nb colis/mois, nb agents, etc.) paramétrables.

### Web (Nuxt)
- Ajouter une page Admin “Facturation”:
  - Affiche plan, statut, prochaine échéance.
  - Boutons: “S’abonner / Gérer abonnement” (redirige Stripe).
- Super-Admin: KPIs (MRR estimé, tenants actifs/suspendus), actions suspendre/activer.

## 4) Vérification (avant livraison)
- Migrations appliquées + seed minimal.
- Tests API: subscribe/unsubscribe + webhook signature + envoi mock.
- Tests mobile: réception foreground/background + navigation vers /track/:id.
- Test manuel bout-en-bout: update statut colis → notif push reçue → tap ouvre détail colis.

## Livrables
- docs/PRD_TrackMyParcel.md + docs/ARCHITECTURE.md + README mis à jour.
- Migrations + modèles + endpoints notifications + service FCM.
- Intégration Flutter FCM + deep linking.
- Facturation Stripe complète (checkout + portal + webhook) + UI admin.
