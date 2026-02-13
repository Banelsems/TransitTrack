import type { HttpContext } from '@adonisjs/core/http'
import ShippingRate from '#models/shipping_rate'
import { shippingRateCreateValidator } from '#validators/shipping_rate_create_validator'
import { shippingRateUpdateValidator } from '#validators/shipping_rate_update_validator'
import AuditLogService from '#services/audit_log_service'

export default class AdminRatesController {
  async index({ tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const rates = await ShippingRate.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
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

  async store(ctx: HttpContext) {
    const { request, tenantDb, response } = ctx
    const payload = await request.validateUsing(shippingRateCreateValidator)

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const rate = await ShippingRate.create(
      {
        tenantId: tenantDb.tenantId,
        countryDestination: payload.country_destination,
        transportType: payload.transport_type,
        pricePerKg: payload.price_per_kg,
        minimumCharge: payload.minimum_charge,
        estimatedDays: payload.estimated_days,
        active: payload.active ?? true,
      },
      { connection: tenantDb.connectionName }
    )
    await AuditLogService.record(ctx, {
      action: 'rate.created',
      entity: 'shipping_rate',
      entityId: rate.id,
      metadata: { transportType: rate.transportType, countryDestination: rate.countryDestination },
    })

    return {
      id: rate.id,
      country_destination: rate.countryDestination,
      transport_type: rate.transportType,
      price_per_kg: rate.pricePerKg,
      minimum_charge: rate.minimumCharge,
      estimated_days: rate.estimatedDays,
      active: rate.active,
    }
  }

  async update(ctx: HttpContext) {
    const { params, request, response, tenantDb } = ctx
    const payload = await request.validateUsing(shippingRateUpdateValidator)

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const rate = await ShippingRate.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('id', params.id)
      .first()

    if (!rate) {
      return response.notFound({ message: 'Rate not found' })
    }

    rate.merge({
      countryDestination: payload.country_destination ?? rate.countryDestination,
      transportType: payload.transport_type ?? rate.transportType,
      pricePerKg: payload.price_per_kg ?? rate.pricePerKg,
      minimumCharge: payload.minimum_charge ?? rate.minimumCharge,
      estimatedDays: payload.estimated_days ?? rate.estimatedDays,
      active: payload.active ?? rate.active,
    })

    await rate.save()
    await AuditLogService.record(ctx, {
      action: 'rate.updated',
      entity: 'shipping_rate',
      entityId: rate.id,
      metadata: { active: rate.active },
    })

    return {
      id: rate.id,
      country_destination: rate.countryDestination,
      transport_type: rate.transportType,
      price_per_kg: rate.pricePerKg,
      minimum_charge: rate.minimumCharge,
      estimated_days: rate.estimatedDays,
      active: rate.active,
    }
  }
}
