import type { HttpContext } from '@adonisjs/core/http'
import Package from '#models/package'
import TrackingEvent from '#models/tracking_event'
import TrackingRouterService from '#services/tracking_router_service'

export default class GlobalSearchController {
  async track({ params, response }: HttpContext) {
    const trackingNumber = params.trackingNumber

    const routed = await TrackingRouterService.resolveTenantForTrackingNumber(trackingNumber)
    if (routed) {
      const pkg = await Package.query({ connection: routed.connectionName })
        .where('tracking_number', trackingNumber)
        .first()

      if (!pkg) {
        return response.notFound({ message: 'Tracking number not found' })
      }

      const events = await TrackingEvent.query({ connection: routed.connectionName })
        .where('package_id', pkg.id)
        .orderBy('occurred_at', 'asc')

      return {
        package: {
          id: pkg.id,
          tracking_number: pkg.trackingNumber,
          status: pkg.status,
          description: pkg.description,
          weight_kg: pkg.weightKg,
          payment_status: pkg.paymentStatus,
          amount_due: pkg.amountDue,
          amount_paid: pkg.amountPaid,
          paid_at: pkg.paidAt?.toISO() ?? null,
          tenant: {
            id: routed.tenant.id,
            name: routed.tenant.name,
            slug: routed.tenant.slug,
            brand_color: routed.tenant.brandColor,
            logo_url: routed.tenant.logoUrl,
          },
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

    const pkg = await Package.query()
      .where('tracking_number', trackingNumber)
      .preload('tenant')
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Tracking number not found' })
    }

    const events = await TrackingEvent.query()
      .where('package_id', pkg.id)
      .orderBy('occurred_at', 'asc')

    return {
      package: {
        id: pkg.id,
        tracking_number: pkg.trackingNumber,
        status: pkg.status,
        description: pkg.description,
        weight_kg: pkg.weightKg,
        payment_status: pkg.paymentStatus,
        amount_due: pkg.amountDue,
        amount_paid: pkg.amountPaid,
        paid_at: pkg.paidAt?.toISO() ?? null,
        tenant: {
          id: pkg.tenant.id,
          name: pkg.tenant.name,
          slug: pkg.tenant.slug,
          brand_color: pkg.tenant.brandColor,
          logo_url: pkg.tenant.logoUrl,
        }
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
