# TransitTrack — View Registry

> Cartographie exhaustive: Vue → Données → API → Statut

## Légende statut

| Statut | Signification |
|--------|---------------|
| ✅ API | Page branchée sur l'API, données dynamiques |
| 🟡 Mock | Données statiques, interactions UI locales uniquement |
| 🔴 Missing | API endpoint manquant, à créer |

---

## Web — Pages publiques

| Vue | Layout | Données actuelles | Ressource métier | API existante | Statut |
|-----|--------|-------------------|------------------|---------------|--------|
| `index.vue` | public | Tenant profile (API) + rates (API) | Tenant, ShippingRate | `GET /api/public/:slug/profile`, `GET /api/public/:slug/rates` | ✅ API |
| `track.vue` | public | Tracking search (API) + URL param pre-fill | Package, TrackingEvent | `POST /api/public/:slug/track`, `GET /api/public/packages/:tracking` | ✅ API |
| `onboarding.vue` | — | Wizard steps (mock) | Tenant (setup) | 🔴 None | 🟡 Mock |

## Web — Pages SaaS (platform)

| Vue | Layout | Données actuelles | Ressource métier | API existante | Statut |
|-----|--------|-------------------|------------------|---------------|--------|
| `platform/index.vue` | saas | Landing statique | — | — | ✅ Static |
| `platform/pricing.vue` | saas | Plans (API) | Plan | `GET /api/platform/plans` | ✅ API |
| `platform/testimonials.vue` | saas | Testimonials (API) | Testimonial | `GET /api/platform/testimonials` | ✅ API |
| `platform/demo.vue` | saas | Demo data (API) | Demo | `GET /api/demo/tracking-numbers`, `GET /api/demo/accounts` | ✅ API |
| `platform/dashboard.vue` | saas | SuperAdmin metrics (mock) | Tenant, Plan, Payment | 🔴 `GET /api/superadmin/metrics` | 🟡 Mock |
| `platform/tenants.vue` | saas | Tenant list (mock) | Tenant | 🔴 `GET /api/superadmin/tenants` | 🟡 Mock |

## Web — Pages admin

| Vue | Layout | Données actuelles | Ressource métier | API existante | Statut |
|-----|--------|-------------------|------------------|---------------|--------|
| `admin/login.vue` | — | Auth (API) | User | `POST /api/admin/auth/login` | ✅ API |
| `admin/index.vue` | admin | Dashboard KPIs (API) | Package, Shipment | `GET /api/admin/dashboard/summary` | ✅ API |
| `admin/reports.vue` | admin | Reports (API) | Package | `GET /api/admin/reports/packages` | ✅ API |
| `admin/rates.vue` | admin | Rates CRUD (API) | ShippingRate | `GET/POST/PATCH /api/admin/rates` | ✅ API |
| `admin/billing.vue` | admin | Billing (API) | BillingSubscription | `GET /api/admin/billing/status` | ✅ API |
| `admin/payments.vue` | admin | Payments (API) | Package (payment) | `PATCH /api/admin/packages/:id/payment` | ✅ API |
| `admin/plans.vue` | admin | Plans CRUD (API) | Plan | `GET/POST/PUT/DELETE /api/admin/plans` | ✅ API |
| `admin/payment-config.vue` | admin | Payment config (API) | PaymentMethod, CustomProvider | `POST/PUT/DELETE /api/admin/payment-methods` | ✅ API |
| `admin/platform-payments.vue` | admin | Platform payments (API) | Payment | `GET /api/admin/payments` | ✅ API |
| `admin/platform-testimonials.vue` | admin | Testimonials moderation (API) | Testimonial | `GET /api/admin/testimonials` | ✅ API |
| `admin/qr.vue` | admin | QR generation (local) | Package | — | ✅ Local |
| `admin/command-center.vue` | admin | KPIs, map, status dist (all mock) | Shipment, Package | 🔴 `GET /api/admin/command-center/summary` | 🟡 Mock |
| `admin/inventory.vue` | admin | Package list + details (all mock) | Package, TrackingEvent | 🔴 `GET /api/admin/packages` (extended) | 🟡 Mock |
| `admin/shipments/create.vue` | admin | Shipment form (mock) | Shipment | 🔴 `POST /api/admin/shipments` | 🟡 Mock |
| `admin/shipments/[id]/label.vue` | admin | Label display (mock) | Package | 🔴 `GET /api/admin/packages/:id/label` | 🟡 Mock |
| `admin/staff.vue` | admin | Staff list + permissions (all mock) | User | 🔴 `GET /api/admin/users` | 🟡 Mock |
| `admin/support.vue` | admin | Ticket list + chat (all mock) | SupportTicket, SupportMessage | 🔴 `GET /api/admin/support/tickets` | 🟡 Mock |
| `admin/global-config.vue` | admin | SMTP/Stripe config + logs (mock) | TenantSettings, AuditLog | 🔴 `GET /api/admin/system/health` | 🟡 Mock |
| `admin/infrastructure.vue` | admin | CPU/Memory/DB metrics (mock) | System | 🔴 `GET /api/admin/system/health` | 🟡 Mock |
| `admin/reputation.vue` | admin | Reputation metrics (mock) | Testimonial | 🔴 `GET /api/admin/testimonials/metrics` | 🟡 Mock |

## Web — Other

| Vue | Layout | Statut |
|-----|--------|--------|
| `portal/index.vue` | — | 🟡 Mock (client portal) |
| `driver/route.vue` | — | 🟡 Mock (driver route) |
| `design-system.vue` | — | ✅ Static (dev tool) |

---

## API Endpoints — À créer

### Shipments (admin, tenant-scoped)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/shipments` | `AdminShipmentsController.index` | List with pagination, search, filters |
| `POST` | `/api/admin/shipments` | `AdminShipmentsController.store` | Create shipment |
| `GET` | `/api/admin/shipments/:id` | `AdminShipmentsController.show` | Detail with packages |
| `PATCH` | `/api/admin/shipments/:id` | `AdminShipmentsController.update` | Update shipment |
| `DELETE` | `/api/admin/shipments/:id` | `AdminShipmentsController.destroy` | Cancel/soft delete |
| `POST` | `/api/admin/shipments/:id/dispatch` | `AdminShipmentsController.dispatch` | Transition status |

### Packages extended (admin, tenant-scoped)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/packages` | `AdminPackagesController.index` | List with pagination, search, filters |
| `GET` | `/api/admin/packages/:id` | `AdminPackagesController.show` | Detail with events |
| `PATCH` | `/api/admin/packages/:id` | `AdminPackagesController.update` | Update package fields |
| `POST` | `/api/admin/packages/:id/events` | `AdminPackagesController.addEvent` | Add tracking event |
| `DELETE` | `/api/admin/packages/:id/events/:eventId` | `AdminPackagesController.removeEvent` | Remove event |
| `GET` | `/api/admin/packages/:id/label` | `AdminPackagesController.label` | Label payload (QR data) |

### Staff/Users (admin, tenant-scoped)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/users` | `AdminUsersController.index` | List with pagination, search, role filter |
| `POST` | `/api/admin/users` | `AdminUsersController.store` | Create/invite user |
| `GET` | `/api/admin/users/:id` | `AdminUsersController.show` | User detail |
| `PATCH` | `/api/admin/users/:id` | `AdminUsersController.update` | Update role, name, active |
| `DELETE` | `/api/admin/users/:id` | `AdminUsersController.destroy` | Deactivate |

### Support (admin, tenant-scoped)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/support/tickets` | `AdminSupportController.index` | List with pagination, filters |
| `POST` | `/api/admin/support/tickets` | `AdminSupportController.store` | Create ticket |
| `GET` | `/api/admin/support/tickets/:id` | `AdminSupportController.show` | Detail with messages |
| `POST` | `/api/admin/support/tickets/:id/messages` | `AdminSupportController.addMessage` | Add message |
| `PATCH` | `/api/admin/support/tickets/:id` | `AdminSupportController.update` | Assign/resolve/close |

### SuperAdmin (global)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/superadmin/tenants` | `SuperAdminTenantsController.index` | List tenants |
| `POST` | `/api/superadmin/tenants` | `SuperAdminTenantsController.store` | Create tenant |
| `GET` | `/api/superadmin/tenants/:id` | `SuperAdminTenantsController.show` | Tenant detail |
| `PATCH` | `/api/superadmin/tenants/:id` | `SuperAdminTenantsController.update` | Update tenant |
| `GET` | `/api/superadmin/metrics` | `SuperAdminTenantsController.metrics` | Platform KPIs |

### System (admin, tenant-scoped)

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/system/health` | `AdminSystemController.health` | DB/Redis/workers status |
| `GET` | `/api/admin/system/audit-logs` | `AdminSystemController.auditLogs` | Audit log list |
| `GET` | `/api/admin/command-center/summary` | `AdminDashboardController.commandCenter` | Aggregated ops data |

### Testimonials extended

| Méthode | Route | Controller | Description |
|---------|-------|------------|-------------|
| `GET` | `/api/admin/testimonials/metrics` | `AdminTestimonialsController.metrics` | Avg rating, flagged count |

---

## DB Migrations — À créer

| Table | Colonnes clés | Raison |
|-------|---------------|--------|
| `support_tickets` | tenant_id, requester_user_id, requester_email, subject, status, priority, assigned_to, sla_due_at | Support desk |
| `support_messages` | ticket_id, author_user_id, author_type, body, created_at | Ticket messages |
| `alter users` | +last_login_at, +invited_at, +invited_by, +is_active | Staff management |

---

## Mobile (Flutter) — Écrans à rendre dynamiques

| Écran | Ressource API | Statut actuel |
|-------|---------------|---------------|
| `home_screen.dart` | Dashboard summary | 🟡 Mock |
| `track_screen.dart` | Package tracking | 🟡 Mock |
| `scan_screen.dart` | Package tracking (QR) | 🟡 Mock |
| `notifications_screen.dart` | Notifications | 🟡 Mock |
| `admin_dashboard_screen.dart` | Dashboard summary | 🟡 Mock |
| `create_shipment_screen.dart` | Shipments CRUD | 🟡 Mock |
| `package_list_screen.dart` | Packages list | 🟡 Mock |
| `team_screen.dart` | Users/Staff | 🟡 Mock |
| `support_screen.dart` | Support tickets | 🟡 Mock |
| `rates_management_screen.dart` | Rates CRUD | 🟡 Mock |
| `tenants_screen.dart` | SuperAdmin tenants | 🟡 Mock |
| `super_admin_dashboard_screen.dart` | SuperAdmin metrics | 🟡 Mock |
| `moderation_screen.dart` | Testimonials | 🟡 Mock |
| `reputation_management_screen.dart` | Testimonials metrics | 🟡 Mock |
| `revenue_stats_screen.dart` | Financial stats | 🟡 Mock |
| `system_status_screen.dart` | System health | 🟡 Mock |
| `logs_screen.dart` | Audit logs | 🟡 Mock |
| `global_config_screen.dart` | Tenant settings | 🟡 Mock |
| `branding_screen.dart` | Tenant profile | 🟡 Mock |
| `subscription_plans_screen.dart` | Plans | 🟡 Mock |
| `payment_proofs_screen.dart` | Payments | 🟡 Mock |
