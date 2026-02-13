import type { HttpContext } from '@adonisjs/core/http'
import Package from '#models/package'
import ShippingRate from '#models/shipping_rate'
import TrackingEvent from '#models/tracking_event'
import { trackValidator } from '#validators/track_validator'

export default class PublicTenantController {
  async profile({ params, response, tenant }: HttpContext) {
    if (params.slug && params.slug !== tenant.slug) {
      return response.notFound({ message: 'Tenant not found' })
    }

    return {
      id: tenant.id,
      name: tenant.name,
      slug: tenant.slug,
      brand_color: tenant.brandColor,
      logo_url: tenant.logoUrl,
      cover_image_url: tenant.coverImageUrl,
      description: tenant.description,
      whatsapp_number: tenant.whatsappNumber,
      address_china: tenant.addressChina,
      address_local: tenant.addressLocal,
      phone_china: tenant.phoneChina,
      phone_local: tenant.phoneLocal,
      working_hours: tenant.workingHours,
      is_demo: tenant.isDemo ?? false,
    }
  }

  async rates({ params, response, tenant, tenantDb }: HttpContext) {
    if (params.slug && params.slug !== tenant.slug) {
      return response.notFound({ message: 'Tenant not found' })
    }

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const rates = await ShippingRate.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('active', true)
      .orderBy('country_destination', 'asc')
      .orderBy('transport_type', 'asc')

    return rates.map((rate) => ({
      id: rate.id,
      country_destination: rate.countryDestination,
      transport_type: rate.transportType,
      price_per_kg: rate.pricePerKg,
      minimum_charge: rate.minimumCharge,
      estimated_days: rate.estimatedDays,
      active: rate.active,
    }))
  }

  async track({ params, request, response, tenant, tenantDb }: HttpContext) {
    if (params.slug && params.slug !== tenant.slug) {
      return response.notFound({ message: 'Tenant not found' })
    }

    const payload = await request.validateUsing(trackValidator)

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('tracking_number', payload.tracking_number)
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Tracking number not found' })
    }

    const events = await TrackingEvent.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('package_id', pkg.id)
      .orderBy('occurred_at', 'asc')

    return {
      package: {
        id: pkg.id,
        tracking_number: pkg.trackingNumber,
        status: pkg.status,
        payment_status: pkg.paymentStatus,
        amount_due: pkg.amountDue,
        amount_paid: pkg.amountPaid,
        paid_at: pkg.paidAt?.toISO() ?? null,
      },
      events: events.map((event) => ({
        id: event.id,
        status: event.status,
        title: event.title,
        description: event.description,
        location: event.location,
        occurred_at: event.occurredAt,
      })),
    }
  }
}
