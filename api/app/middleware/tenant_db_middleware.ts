import type { HttpContext } from '@adonisjs/core/http'
import Tenant from '#models/tenant'
import TenantConnectionManager from '#services/tenant_connection_manager'

export default class TenantDbMiddleware {
  async handle(ctx: HttpContext, next: () => Promise<void>) {
    if (!ctx.tenant) {
      return next()
    }

    const connectionName = TenantConnectionManager.ensureConnection(ctx.tenant)
    const localTenant = await Tenant.query({ connection: connectionName })
      .where('slug', ctx.tenant.slug)
      .first()

    if (!localTenant) {
      return ctx.response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    ctx.tenantDb = { connectionName, tenantId: localTenant.id }
    await next()
  }
}

