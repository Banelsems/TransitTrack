# API

## Public (sans auth)

- `GET /api/public/packages/:trackingNumber`
  - Routage master → tenant DB via `package_routes`
  - Réponse: `package` + `events`
- `POST /api/public/packages/:trackingNumber/subscribe`
  - Body: `{ "email": "..." }` ou `{ "push_token": "..." }`
  - Réponse: `subscription` + `unsubscribe_token`
- `POST /api/public/packages/:trackingNumber/unsubscribe`
  - Body: `{ "token": "..." }`

- `GET /api/public/:slug/profile`
- `GET /api/public/:slug/rates`
- `POST /api/public/:slug/track`
  - Body: `{ "tracking_number": "..." }`

## Admin (JWT)

- `POST /api/admin/auth/login`
  - Header: `x-tenant-slug: <slug>` (ou sous-domaine)
  - Body: `{ "email": "...", "password": "..." }`
  - Réponse: `{ "token": "..." }`

Routes protégées (headers: `Authorization: Bearer <token>` + `x-tenant-slug`):

- `GET /api/admin/dashboard/summary`
- `GET /api/admin/reports/packages`
  - Query: `status`, `payment_status`, `from`, `to`, `page`, `per_page`
- Exports:
  - `GET /api/admin/exports/packages.csv`
  - `GET /api/admin/exports/packages.xlsx`
  - `GET /api/admin/exports/packages.pdf`
- Tarifs:
  - `GET /api/admin/rates`
  - `POST /api/admin/rates`
  - `PATCH /api/admin/rates/:id`
- Paiements:
  - `GET /api/admin/packages/by-tracking/:trackingNumber`
  - `PATCH /api/admin/packages/:id/payment`
- Facturation (Stripe):
  - `GET /api/admin/billing/status`
  - `POST /api/admin/billing/checkout`
  - `POST /api/admin/billing/portal`

