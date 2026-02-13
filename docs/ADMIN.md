# Admin

## Web (Nuxt)

Pages:

- `/admin` Dashboard
- `/admin/reports` Rapports + exports
- `/admin/rates` Tarifs
- `/admin/payments` Paiements
- `/admin/qr` QR code
- `/admin/billing` Facturation

Authentification:

- Login via `POST /api/admin/auth/login` avec `x-tenant-slug`
- Stockage du token côté navigateur (`admin_token`)

## Audit

Certaines actions admin écrivent dans `tenant_audit_logs` (tenant DB):

- Création/mise à jour tarifs
- Mise à jour paiement d’un colis

