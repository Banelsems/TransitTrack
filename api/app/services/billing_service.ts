import { DateTime } from 'luxon'
import BillingCustomer from '#models/billing_customer'
import BillingSubscription from '#models/billing_subscription'
import type Tenant from '#models/tenant'
import { getStripe } from '#services/stripe_client'

export function stripeIsConfigured() {
  return Boolean(process.env.STRIPE_SECRET_KEY && process.env.STRIPE_PRICE_ID)
}

export async function getOrCreateStripeCustomerIdForTenant(tenant: Tenant) {
  const existing = await BillingCustomer.query().where('tenant_id', tenant.id).first()
  if (existing) return existing.stripeCustomerId

  const stripe = getStripe()
  const customer = await stripe.customers.create({
    name: tenant.name,
    metadata: { tenant_id: String(tenant.id), tenant_slug: tenant.slug },
  })

  await BillingCustomer.create({
    tenantId: tenant.id,
    stripeCustomerId: customer.id,
  })

  return customer.id
}

export async function createCheckoutSessionForTenant(params: {
  tenant: Tenant
  origin: string | null
}) {
  if (!process.env.STRIPE_PRICE_ID) {
    throw new Error('STRIPE_PRICE_ID is not configured')
  }

  const stripe = getStripe()
  const customerId = await getOrCreateStripeCustomerIdForTenant(params.tenant)

  const baseUrl = params.origin ?? process.env.LANDING_URL ?? 'http://localhost:3000'
  const successUrl = process.env.STRIPE_SUCCESS_URL ?? `${baseUrl}/admin/billing?success=1`
  const cancelUrl = process.env.STRIPE_CANCEL_URL ?? `${baseUrl}/admin/billing?canceled=1`

  const session = await stripe.checkout.sessions.create({
    mode: 'subscription',
    customer: customerId,
    line_items: [{ price: process.env.STRIPE_PRICE_ID, quantity: 1 }],
    success_url: successUrl,
    cancel_url: cancelUrl,
    client_reference_id: String(params.tenant.id),
    metadata: { tenant_id: String(params.tenant.id), tenant_slug: params.tenant.slug },
    subscription_data: {
      metadata: { tenant_id: String(params.tenant.id), tenant_slug: params.tenant.slug },
    },
  })

  if (!session.url) {
    throw new Error('Stripe session URL missing')
  }

  return session.url
}

export async function createBillingPortalSession(params: { tenant: Tenant; origin: string | null }) {
  const stripe = getStripe()
  const customer = await BillingCustomer.query().where('tenant_id', params.tenant.id).first()
  if (!customer) {
    throw new Error('No billing customer')
  }

  const baseUrl = params.origin ?? process.env.LANDING_URL ?? 'http://localhost:3000'
  const returnUrl = `${baseUrl}/admin/billing`

  const session = await stripe.billingPortal.sessions.create({
    customer: customer.stripeCustomerId,
    return_url: returnUrl,
  })

  return session.url
}

export async function upsertBillingSubscription(params: {
  tenantId: number
  stripeSubscriptionId: string
  stripePriceId: string | null
  status: string
  currentPeriodEndUnix: number | null
  cancelAtPeriodEnd: boolean
}) {
  const existing = await BillingSubscription.query()
    .where('stripe_subscription_id', params.stripeSubscriptionId)
    .first()

  const currentPeriodEnd =
    params.currentPeriodEndUnix !== null ? DateTime.fromSeconds(params.currentPeriodEndUnix).toUTC() : null

  if (existing) {
    existing.tenantId = params.tenantId
    existing.stripePriceId = params.stripePriceId
    existing.status = params.status
    existing.currentPeriodEnd = currentPeriodEnd
    existing.cancelAtPeriodEnd = params.cancelAtPeriodEnd
    await existing.save()
    return existing
  }

  return await BillingSubscription.create({
    tenantId: params.tenantId,
    stripeSubscriptionId: params.stripeSubscriptionId,
    stripePriceId: params.stripePriceId,
    status: params.status,
    currentPeriodEnd,
    cancelAtPeriodEnd: params.cancelAtPeriodEnd,
  })
}
