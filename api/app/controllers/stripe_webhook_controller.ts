import type { HttpContext } from '@adonisjs/core/http'
import Stripe from 'stripe'
import { DateTime } from 'luxon'
import BillingCustomer from '#models/billing_customer'
import StripeWebhookEvent from '#models/stripe_webhook_event'
import { getStripe } from '#services/stripe_client'
import { upsertBillingSubscription } from '#services/billing_service'

function extractTenantId(value: unknown) {
  const n = Number(value)
  return Number.isFinite(n) ? n : null
}

function extractStringId(value: unknown) {
  return typeof value === 'string' ? value : null
}

export default class StripeWebhookController {
  async handle({ request, response }: HttpContext) {
    if (!process.env.STRIPE_WEBHOOK_SECRET || !process.env.STRIPE_SECRET_KEY) {
      return response.badRequest({ message: 'Stripe non configuré' })
    }

    const signature = request.header('stripe-signature')
    const rawBody = request.raw()

    if (!signature || !rawBody) {
      return response.badRequest({ message: 'Signature manquante' })
    }

    const stripe = getStripe()

    let event: Stripe.Event
    try {
      event = stripe.webhooks.constructEvent(rawBody, signature, process.env.STRIPE_WEBHOOK_SECRET)
    } catch {
      return response.badRequest({ message: 'Signature invalide' })
    }

    const existing = await StripeWebhookEvent.query().where('stripe_event_id', event.id).first()
    if (existing) {
      return { received: true }
    }

    const record = await StripeWebhookEvent.create({
      stripeEventId: event.id,
      type: event.type,
      payload: event as any,
      receivedAt: DateTime.utc(),
      processedAt: null,
      error: null,
    })

    try {
      await this.processEvent(stripe, event)
      record.processedAt = DateTime.utc()
      await record.save()
    } catch (error: any) {
      record.processedAt = DateTime.utc()
      record.error = error?.message ?? 'Webhook processing failed'
      await record.save()
    }

    return { received: true }
  }

  private async processEvent(stripe: Stripe, event: Stripe.Event) {
    if (event.type === 'checkout.session.completed') {
      const session = event.data.object as Stripe.Checkout.Session
      const tenantId = extractTenantId(session.client_reference_id ?? session.metadata?.tenant_id)
      if (!tenantId) return

      const stripeCustomerId = extractStringId(session.customer)
      if (stripeCustomerId) {
        const existing = await BillingCustomer.query().where('tenant_id', tenantId).first()
        if (existing) {
          existing.stripeCustomerId = stripeCustomerId
          await existing.save()
        } else {
          await BillingCustomer.create({ tenantId, stripeCustomerId })
        }
      }

      const subscriptionId = extractStringId(session.subscription)
      if (!subscriptionId) return

      const subscription = await stripe.subscriptions.retrieve(subscriptionId)
      const priceId =
        subscription.items.data[0]?.price?.id ? String(subscription.items.data[0].price.id) : null

      await upsertBillingSubscription({
        tenantId,
        stripeSubscriptionId: subscription.id,
        stripePriceId: priceId,
        status: subscription.status,
        currentPeriodEndUnix: subscription.current_period_end ?? null,
        cancelAtPeriodEnd: Boolean(subscription.cancel_at_period_end),
      })
      return
    }

    if (
      event.type === 'customer.subscription.created' ||
      event.type === 'customer.subscription.updated' ||
      event.type === 'customer.subscription.deleted'
    ) {
      const subscription = event.data.object as Stripe.Subscription
      const fromMetadata = extractTenantId(subscription.metadata?.tenant_id)

      const customerId =
        typeof subscription.customer === 'string' ? subscription.customer : subscription.customer.id
      const customer = await BillingCustomer.query()
        .where('stripe_customer_id', customerId)
        .first()

      const tenantId = fromMetadata ?? customer?.tenantId ?? null
      if (!tenantId) return

      const priceId =
        subscription.items.data[0]?.price?.id ? String(subscription.items.data[0].price.id) : null

      await upsertBillingSubscription({
        tenantId,
        stripeSubscriptionId: subscription.id,
        stripePriceId: priceId,
        status: subscription.status,
        currentPeriodEndUnix: subscription.current_period_end ?? null,
        cancelAtPeriodEnd: Boolean(subscription.cancel_at_period_end),
      })
      return
    }
  }
}
