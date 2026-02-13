import type { HttpContext } from '@adonisjs/core/http'
import { DateTime } from 'luxon'
import Package from '#models/package'
import { packagePaymentUpdateValidator } from '#validators/package_payment_update_validator'
import AuditLogService from '#services/audit_log_service'

export default class AdminPackagesController {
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
