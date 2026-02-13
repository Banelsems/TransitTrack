# Déploiement

## Pré-requis

- PostgreSQL
- (Optionnel) Redis (`REDIS_URL`) pour cache/rate-limit
- (Optionnel) SMTP pour notifications email (`SMTP_HOST`, `SMTP_PORT`, `SMTP_FROM`)
- (Optionnel) Stripe pour billing (`STRIPE_SECRET_KEY`, webhook)

## Variables d’environnement (API)

- DB: `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_DATABASE`
- Multi-tenant:
  - `BASE_DOMAIN` (ex: `transittrack.com`)
  - `LANDING_URL` (ex: `https://transittrack.com`)
- JWT:
  - `JWT_SECRET` (sinon fallback `APP_KEY`)
  - `JWT_EXPIRES_IN` (ex: `7d`)
- Redis (optionnel): `REDIS_URL`

## Provisioning d’un tenant

- Créer DB + migrations + seed:
  - `node ace tenant:provision <slug> --migrate --seed`
- Migrer uniquement:
  - `node ace tenant:provision <slug> --migrate --skip-create-db`

Le provisioning enregistre la connexion `tenant_<slug>` et exécute les migrations/seeders sur la tenant DB.

