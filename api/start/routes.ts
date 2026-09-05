/*
|--------------------------------------------------------------------------
| Routes file
|--------------------------------------------------------------------------
|
| The routes file is used for defining the HTTP routes.
|
*/

import router from '@adonisjs/core/services/router'
import { middleware } from '#start/kernel'
import AdminAuthController from '#controllers/admin_auth_controller'
import AdminBillingController from '#controllers/admin_billing_controller'
import AdminPackagesController from '#controllers/admin_packages_controller'
import AdminRatesController from '#controllers/admin_rates_controller'
import AdminDashboardController from '#controllers/admin_dashboard_controller'
import AdminReportsController from '#controllers/admin_reports_controller'
import AdminExportsController from '#controllers/admin_exports_controller'
import NotificationsController from '#controllers/notifications_controller'
import PublicNotificationsController from '#controllers/public_notifications_controller'
import PublicTenantController from '#controllers/public_tenant_controller'
import PaymentsController from '#controllers/payments_controller'
import AdminPaymentsController from '#controllers/admin_payments_controller'
import TestimonialsController from '#controllers/testimonials_controller'
import AdminTestimonialsController from '#controllers/admin_testimonials_controller'
import DemoController from '#controllers/demo_controller'
import AdminPlansController from '#controllers/admin_plans_controller'
import AdminShipmentsController from '#controllers/admin_shipments_controller'
import AdminUsersController from '#controllers/admin_users_controller'
import AdminSupportController from '#controllers/admin_support_controller'
import AdminSystemController from '#controllers/admin_system_controller'
import SuperAdminTenantsController from '#controllers/super_admin_tenants_controller'
const GlobalSearchController = () => import('#controllers/global_search_controller')
const StripeWebhookController = () => import('#controllers/stripe_webhook_controller')

// Health check endpoint (used by Docker healthcheck + load balancers)
router.get('/health', async ({ response }) => {
  return response.ok({ status: 'ok', timestamp: new Date().toISOString() })
})

router.get('/api/public/packages/:trackingNumber', [GlobalSearchController, 'track']).use(middleware.rateLimit())
router.post('/api/public/packages/:trackingNumber/subscribe', [PublicNotificationsController, 'subscribe']).use(middleware.rateLimit())
router.post('/api/public/packages/:trackingNumber/unsubscribe', [PublicNotificationsController, 'unsubscribe']).use(middleware.rateLimit())

router.post('/api/stripe/webhook', [StripeWebhookController, 'handle'])

router.group(() => {
  router.get('/profile', [PublicTenantController, 'profile'])
  router.get('/rates', [PublicTenantController, 'rates'])
  router.post('/track', [PublicTenantController, 'track'])
}).prefix('/api/public/:slug')
  .use(middleware.rateLimit())
  .use(middleware.tenantDb())

router.group(() => {
  router.post('/auth/login', [AdminAuthController, 'login'])
}).prefix('/api/admin')
  .use(middleware.rateLimit())
  .use(middleware.tenantDb())

router
  .group(() => {
    router.get('/billing/status', [AdminBillingController, 'status'])
    router.post('/billing/checkout', [AdminBillingController, 'checkout'])
    router.post('/billing/portal', [AdminBillingController, 'portal'])
  })
  .prefix('/api/admin')
  .use(middleware.tenantDb())
  .use(middleware.adminJwt())

router
  .group(() => {
    router.get('/dashboard/summary', [AdminDashboardController, 'summary'])
    router.get('/reports/packages', [AdminReportsController, 'packages'])
    router.get('/exports/packages.csv', [AdminExportsController, 'packagesCsv'])
    router.get('/exports/packages.xlsx', [AdminExportsController, 'packagesXlsx'])
    router.get('/exports/packages.pdf', [AdminExportsController, 'packagesPdf'])
    router.get('/rates', [AdminRatesController, 'index'])
    router.post('/rates', [AdminRatesController, 'store'])
    router.patch('/rates/:id', [AdminRatesController, 'update'])
    // Packages CRUD
    router.get('/packages', [AdminPackagesController, 'index'])
    router.get('/packages/:id', [AdminPackagesController, 'show'])
    router.patch('/packages/:id', [AdminPackagesController, 'update'])
    router.post('/packages/:id/events', [AdminPackagesController, 'addEvent'])
    router.delete('/packages/:id/events/:eventId', [AdminPackagesController, 'removeEvent'])
    router.get('/packages/:id/label', [AdminPackagesController, 'label'])
    router.get('/packages/by-tracking/:trackingNumber', [AdminPackagesController, 'findByTrackingNumber'])
    router.patch('/packages/:id/payment', [AdminPackagesController, 'updatePayment'])

    // Shipments CRUD
    router.get('/shipments', [AdminShipmentsController, 'index'])
    router.post('/shipments', [AdminShipmentsController, 'store'])
    router.get('/shipments/:id', [AdminShipmentsController, 'show'])
    router.patch('/shipments/:id', [AdminShipmentsController, 'update'])
    router.delete('/shipments/:id', [AdminShipmentsController, 'destroy'])
    router.post('/shipments/:id/dispatch', [AdminShipmentsController, 'dispatch'])

    // Staff/Users CRUD
    router.get('/users', [AdminUsersController, 'index'])
    router.post('/users', [AdminUsersController, 'store'])
    router.get('/users/:id', [AdminUsersController, 'show'])
    router.patch('/users/:id', [AdminUsersController, 'update'])
    router.delete('/users/:id', [AdminUsersController, 'destroy'])

    // Support tickets
    router.get('/support/tickets', [AdminSupportController, 'index'])
    router.post('/support/tickets', [AdminSupportController, 'store'])
    router.get('/support/tickets/:id', [AdminSupportController, 'show'])
    router.post('/support/tickets/:id/messages', [AdminSupportController, 'addMessage'])
    router.patch('/support/tickets/:id', [AdminSupportController, 'update'])

    // System
    router.get('/system/health', [AdminSystemController, 'health'])
    router.get('/system/audit-logs', [AdminSystemController, 'auditLogs'])
    router.get('/command-center/summary', [AdminSystemController, 'commandCenterSummary'])

    // Notifications
    router.post('/device-token', [NotificationsController, 'registerDevice'])
    router.delete('/device-token', [NotificationsController, 'removeDevice'])
    router.get('/notifications', [NotificationsController, 'index'])
    router.patch('/notifications/:id/read', [NotificationsController, 'markAsRead'])
  })
  .prefix('/api/admin')
  .use(middleware.tenantDb())
  .use(middleware.adminJwt())
  .use(middleware.tenantBilling())

// ─── Platform Public Routes (no tenant required) ────────────────────────────
router.group(() => {
  router.get('/plans', [PaymentsController, 'plans'])
  router.get('/payments/methods', [PaymentsController, 'methods'])
  router.get('/payments/custom-providers', [PaymentsController, 'customProviders'])
  router.post('/payments/initiate', [PaymentsController, 'initiate'])
  router.get('/payments/:id', [PaymentsController, 'show'])
  router.post('/payments/:id/proof', [PaymentsController, 'submitProof'])
  router.post('/payments/:id/cancel', [PaymentsController, 'cancel'])

  router.get('/testimonials', [TestimonialsController, 'index'])
  router.get('/testimonials/featured', [TestimonialsController, 'featured'])
  router.get('/testimonials/stats', [TestimonialsController, 'stats'])
  router.post('/testimonials', [TestimonialsController, 'store'])
  router.post('/testimonials/:id/reactions', [TestimonialsController, 'toggleReaction'])
}).prefix('/api/platform')
  .use(middleware.rateLimit())

// ─── Demo Public Routes (no tenant required) ────────────────────────────────
router.group(() => {
  router.get('/tracking-numbers', [DemoController, 'trackingNumbers'])
  router.get('/track/:number', [DemoController, 'track'])
  router.get('/accounts', [DemoController, 'accounts'])
  router.post('/login', [DemoController, 'login'])
}).prefix('/api/demo')
  .use(middleware.rateLimit())

// ─── SuperAdmin Routes (payments + testimonials management) ──────────────────
router.group(() => {
  // Payments management
  router.get('/payments', [AdminPaymentsController, 'index'])
  router.get('/payments/pending', [AdminPaymentsController, 'pending'])
  router.put('/payments/:id/validate', [AdminPaymentsController, 'validate'])
  router.put('/payments/:id/reject', [AdminPaymentsController, 'reject'])
  router.post('/payment-methods', [AdminPaymentsController, 'createMethod'])
  router.put('/payment-methods/:id', [AdminPaymentsController, 'updateMethod'])
  router.delete('/payment-methods/:id', [AdminPaymentsController, 'deleteMethod'])
  router.post('/custom-providers', [AdminPaymentsController, 'createProvider'])
  router.put('/custom-providers/:id', [AdminPaymentsController, 'updateProvider'])
  router.delete('/custom-providers/:id', [AdminPaymentsController, 'deleteProvider'])

  // Testimonials management
  router.get('/testimonials', [AdminTestimonialsController, 'index'])
  router.get('/testimonials/pending', [AdminTestimonialsController, 'pending'])
  router.get('/testimonials/metrics', [AdminTestimonialsController, 'metrics'])
  router.put('/testimonials/:id/moderate', [AdminTestimonialsController, 'moderate'])
  router.put('/testimonials/:id/feature', [AdminTestimonialsController, 'feature'])
  router.post('/testimonials/:id/reply', [AdminTestimonialsController, 'reply'])
  router.delete('/testimonials/:id', [AdminTestimonialsController, 'destroy'])

  // Plans management
  router.get('/plans', [AdminPlansController, 'index'])
  router.get('/plans/:id', [AdminPlansController, 'show'])
  router.post('/plans', [AdminPlansController, 'store'])
  router.put('/plans/:id', [AdminPlansController, 'update'])
  router.delete('/plans/:id', [AdminPlansController, 'destroy'])

  // Demo management
  router.post('/demo/seed', [DemoController, 'seed'])
  router.post('/demo/reset', [DemoController, 'reset'])
}).prefix('/api/admin')
  .use(middleware.tenantDb())
  .use(middleware.adminJwt())

// ─── SuperAdmin Tenants Routes ───────────────────────────────────────────────
router.group(() => {
  router.get('/tenants', [SuperAdminTenantsController, 'index'])
  router.post('/tenants', [SuperAdminTenantsController, 'store'])
  router.get('/tenants/:id', [SuperAdminTenantsController, 'show'])
  router.patch('/tenants/:id', [SuperAdminTenantsController, 'update'])
  router.get('/metrics', [SuperAdminTenantsController, 'metrics'])
}).prefix('/api/superadmin')
  .use(middleware.adminJwt())
