import type { HttpContext } from '@adonisjs/core/http'
import { DateTime } from 'luxon'
import Package from '#models/package'
import TrackingEvent from '#models/tracking_event'
import { packagePaymentUpdateValidator } from '#validators/package_payment_update_validator'
import AuditLogService from '#services/audit_log_service'

export default class AdminPackagesController {
  async index({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const search = request.input('search', '')
    const status = request.input('status', '')
    const paymentStatus = request.input('payment_status', '')
    const shipmentId = request.input('shipment_id', '')

    let query = Package.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)

    if (search) {
      query = query.where((q) => {
        q.whereILike('tracking_number', `%${search}%`)
          .orWhereILike('description', `%${search}%`)
      })
    }
    if (status) {
      query = query.where('status', status)
    }
    if (paymentStatus) {
      query = query.where('payment_status', paymentStatus)
    }
    if (shipmentId) {
      query = query.where('shipment_id', shipmentId)
    }

    const packages = await query
      .preload('shipment')
      .withCount('trackingEvents')
      .orderBy('created_at', 'desc')
      .paginate(page, limit)

    return response.ok(packages)
  }

  async show({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .preload('shipment')
      .preload('trackingEvents', (q) => q.orderBy('createdAt', 'desc'))
      .firstOrFail()

    return response.ok(pkg)
  }

  async update({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const data = request.only([
      'status', 'weightKg', 'description', 'shipmentId',
    ])

    pkg.merge(data)
    await pkg.save()

    return response.ok(pkg)
  }

  async addEvent({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const event = await TrackingEvent.create(
      {
        packageId: pkg.id,
        tenantId: tenantDb.tenantId,
        status: request.input('status', pkg.status),
        title: request.input('title'),
        description: request.input('description', null),
        location: request.input('location', null),
        occurredAt: request.input('occurredAt') || new Date().toISOString(),
      },
      { connection: tenantDb.connectionName }
    )

    return response.created(event)
  }

  async removeEvent({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    // Verify package belongs to tenant
    await Package.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const event = await TrackingEvent.query({ connection: tenantDb.connectionName })
      .where('id', params.eventId)
      .where('package_id', params.id)
      .firstOrFail()

    await event.delete()

    return response.ok({ message: 'Event removed' })
  }

  async label({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .preload('shipment')
      .firstOrFail()

    return response.ok({
      tracking_number: pkg.trackingNumber,
      weight_kg: pkg.weightKg,
      description: pkg.description,
      status: pkg.status,
      shipment_reference: pkg.shipment?.reference || null,
      transport_type: pkg.shipment?.transportType || null,
      origin: pkg.shipment?.origin || null,
      destination: pkg.shipment?.destination || null,
      qr_data: `https://transittrack.com/track?tracking=${pkg.trackingNumber}`,
    })
  }

  async findByTrackingNumber({ params, tenantDb, response }: HttpContext) {
    const trackingNumber = params.trackingNumber

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('tracking_number', trackingNumber)
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Tracking number not found' })
    }

    return {
      id: pkg.id,
      tracking_number: pkg.trackingNumber,
      status: pkg.status,
      payment_status: pkg.paymentStatus,
      amount_due: pkg.amountDue,
      amount_paid: pkg.amountPaid,
      paid_at: pkg.paidAt?.toISO() ?? null,
      payment_method: pkg.paymentMethod,
      receipt_ref: pkg.receiptRef,
    }
  }

  async updatePayment(ctx: HttpContext) {
    const { params, request, tenantDb, response } = ctx
    const packageId = Number(params.id)
    if (!Number.isFinite(packageId)) {
      return response.badRequest({ message: 'Invalid package id' })
    }

    const payload = await request.validateUsing(packagePaymentUpdateValidator)

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const pkg = await Package.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('id', packageId)
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Package not found' })
    }

    pkg.paymentStatus = payload.payment_status
    pkg.amountDue = payload.amount_due ?? pkg.amountDue
    pkg.amountPaid = payload.amount_paid ?? pkg.amountPaid
    pkg.paymentMethod = payload.payment_method ?? pkg.paymentMethod
    pkg.receiptRef = payload.receipt_ref ?? pkg.receiptRef

    if (payload.paid_at) {
      const parsed = DateTime.fromISO(payload.paid_at)
      if (!parsed.isValid) {
        return response.badRequest({ message: 'paid_at invalide' })
      }
      pkg.paidAt = parsed.toUTC()
    } else if (payload.payment_status === 'PAID') {
      pkg.paidAt = pkg.paidAt ?? DateTime.utc()
    } else if (payload.payment_status === 'UNPAID') {
      pkg.paidAt = null
    }

    await pkg.save()
    await AuditLogService.record(ctx, {
      action: 'package.payment_updated',
      entity: 'package',
      entityId: pkg.id,
      metadata: { paymentStatus: pkg.paymentStatus, amountPaid: pkg.amountPaid, amountDue: pkg.amountDue },
    })

    return {
      id: pkg.id,
      payment_status: pkg.paymentStatus,
      amount_due: pkg.amountDue,
      amount_paid: pkg.amountPaid,
      paid_at: pkg.paidAt?.toISO() ?? null,
      payment_method: pkg.paymentMethod,
      receipt_ref: pkg.receiptRef,
    }
  }
}
