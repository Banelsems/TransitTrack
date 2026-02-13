# Démo (3 transitaires)

## Provisioning

- Crée et peuple 3 tenants: `demo`, `cargo`, `air`
- Construit la table master `package_routes` pour le routage global

Commande:

- `cd api`
- `node ace tenant:provision:demo --migrate --seed`

## Exemples

Tracking global (sans slug):

- `GET /api/public/packages/TRK-DEMO-CREATED-0`
- `GET /api/public/packages/TRK-CARGO-IN_TRANSIT-1`
- `GET /api/public/packages/TRK-AIR-DELIVERED-0`

Endpoints tenant-scopés:

- `GET /api/public/demo/profile`
- `GET /api/public/cargo/rates`
- `POST /api/public/air/track` avec `{ "tracking_number": "TRK-AIR-CREATED-0" }`

Admin:

- Login: `POST /api/admin/auth/login` avec header `x-tenant-slug: demo`
- Identifiants seed: `admin@<slug>.com` / `password`

