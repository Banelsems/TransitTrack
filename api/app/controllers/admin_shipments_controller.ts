import type { HttpContext } from '@adonisjs/core/http'
import Shipment from '#models/shipment'

export default class AdminShipmentsController {
  async index({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const search = request.input('search', '')
    const status = request.input('status', '')
    const transportType = request.input('transport_type', '')
    const sortBy = request.input('sort_by', 'created_at')
    const sortDir = request.input('sort_dir', 'desc')

    let query = Shipment.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)

    if (search) {
      query = query.where((q) => {
        q.whereILike('reference', `%${search}%`)
          .orWhereILike('origin', `%${search}%`)
          .orWhereILike('destination', `%${search}%`)
          .orWhereILike('carrier', `%${search}%`)
      })
    }

    if (status) {
      query = query.where('status', status)
    }

    if (transportType) {
      query = query.where('transport_type', transportType)
    }

    const shipments = await query
      .withCount('packages')
      .orderBy(sortBy, sortDir as 'asc' | 'desc')
      .paginate(page, limit)

    return response.ok(shipments)
  }

  async store({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const data = request.only([
      'reference', 'status', 'transportType', 'origin', 'destination',
      'carrier', 'notes', 'departedAt', 'arrivedAt', 'estimatedArrival',
    ])

    const shipment = await Shipment.create(
      { ...data, tenantId: tenantDb.tenantId },
      { connection: tenantDb.connectionName }
    )

    return response.created(shipment)
  }

  async show({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const shipment = await Shipment.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .preload('packages', (q) => q.orderBy('createdAt', 'desc'))
      .firstOrFail()

    return response.ok(shipment)
  }

  async update({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const shipment = await Shipment.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const data = request.only([
      'reference', 'status', 'transportType', 'origin', 'destination',
      'carrier', 'notes', 'departedAt', 'arrivedAt', 'estimatedArrival',
    ])

    shipment.merge(data)
    await shipment.save()

    return response.ok(shipment)
  }

  async destroy({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const shipment = await Shipment.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    shipment.status = 'CANCELLED'
    await shipment.save()

    return response.ok({ message: 'Shipment cancelled' })
  }

  async dispatch({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const shipment = await Shipment.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    if (shipment.status === 'CANCELLED' || shipment.status === 'DELIVERED') {
      return response.badRequest({ message: `Cannot dispatch a ${shipment.status} shipment` })
    }

    shipment.status = 'IN_TRANSIT'
    shipment.departedAt = request.input('departedAt') || new Date().toISOString()
    await shipment.save()

    return response.ok(shipment)
  }
}
