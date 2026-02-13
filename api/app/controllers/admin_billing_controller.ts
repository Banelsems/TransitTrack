import type { HttpContext } from '@adonisjs/core/http'
import BillingSubscription from '#models/billing_subscription'
import {
  createBillingPortalSession,
  createCheckoutSessionForTenant,
  stripeIsConfigured,
} from '#services/billing_service'

export default class AdminBillingController {
  async status({ tenant }: HttpContext) {
    const subscription = await BillingSubscription.query().where('tenant_id', tenant.id).first()

    return {
      stripe_configured: stripeIsConfigured(),
      tenant_suspended: tenant.suspended,
      subscription: subscription
        ? {
            status: subscription.status,
            current_period_end: subscription.currentPeriodEnd?.toISO() ?? null,
            cancel_at_period_end: subscription.cancelAtPeriodEnd,
          }
        : null,
    }
  }

  async checkout({ tenant, request, response }: HttpContext) {
    if (!stripeIsConfigured()) {
      return response.badRequest({ message: 'Stripe non configuré' })
    }

    const url = await createCheckoutSessionForTenant({
      tenant,
      origin: request.header('origin') ?? null,
    })

    return { url }
  }

  async portal({ tenant, request, response }: HttpContext) {
    if (!process.env.STRIPE_SECRET_KEY) {
      return response.badRequest({ message: 'Stripe non configuré' })
    }

    try {
      const url = await createBillingPortalSession({
        tenant,
        origin: request.header('origin') ?? null,
      })
      return { url }
    } catch (error: any) {
      return response.badRequest({ message: error?.message ?? 'Portail indisponible' })
    }
  }
}
