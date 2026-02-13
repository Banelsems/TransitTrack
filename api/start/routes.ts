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
    router.get('/packages/by-tracking/:trackingNumber', [AdminPackagesController, 'findByTrackingNumber'])
    router.patch('/packages/:id/payment', [AdminPackagesController, 'updatePayment'])
    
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
