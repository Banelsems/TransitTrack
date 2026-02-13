import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'

export default class AdminReportsController {
  async packages({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const status = request.input('status') as string | undefined
    const paymentStatus = request.input('payment_status') as string | undefined
    const from = request.input('from') as string | undefined
    const to = request.input('to') as string | undefined
    const page = Number(request.input('page') ?? 1)
    const perPage = Math.min(Number(request.input('per_page') ?? 25), 100)

    const connection = db.connection(tenantDb.connectionName)
    const base = connection
      .from('packages')
      .where('tenant_id', tenantDb.tenantId)
      .orderBy('updated_at', 'desc')

    if (status) base.andWhere('status', status)
    if (paymentStatus) base.andWhere('payment_status', paymentStatus)
    if (from) base.andWhere('created_at', '>=', from)
    if (to) base.andWhere('created_at', '<=', to)

    const [{ total }] = await base.clone().count('* as total')
    const rows = await base.clone().offset((page - 1) * perPage).limit(perPage)

    return {
      meta: { page, per_page: perPage, total: Number(total) },
      data: rows,
    }
  }
}

