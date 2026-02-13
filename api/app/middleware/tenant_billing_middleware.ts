import type { HttpContext } from '@adonisjs/core/http'
import BillingSubscription from '#models/billing_subscription'

function stripeIsConfigured() {
  return Boolean(process.env.STRIPE_SECRET_KEY)
}

export function isActiveSubscriptionStatus(status: string) {
  return status === 'active' || status === 'trialing'
}

export default class TenantBillingMiddleware {
  async handle(ctx: HttpContext, next: () => Promise<void>) {
    if (!stripeIsConfigured()) {
      return next()
    }

    if (ctx.request.url().startsWith('/api/admin/billing')) {
      return next()
    }

    if (ctx.tenant.suspended) {
      return ctx.response.forbidden({ message: 'Compte suspendu' })
    }

    const subscription = await BillingSubscription.query().where('tenant_id', ctx.tenant.id).first()
    if (!subscription) {
      return ctx.response.status(402).send({ message: 'Abonnement requis' })
    }

    if (!isActiveSubscriptionStatus(subscription.status)) {
      return ctx.response.status(402).send({ message: 'Abonnement inactif' })
    }

    return next()
  }
}
