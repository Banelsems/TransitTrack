import type { HttpContext } from '@adonisjs/core/http'
import User from '#models/user'
import { verifyAdminJwt } from '#services/jwt_service'

export default class AdminJwtMiddleware {
  async handle(ctx: HttpContext, next: () => Promise<void>) {
    const authorization = ctx.request.header('authorization')
    if (!authorization || !authorization.startsWith('Bearer ')) {
      return ctx.response.unauthorized({ message: 'Missing bearer token' })
    }

    const token = authorization.slice('Bearer '.length).trim()
    let payload: ReturnType<typeof verifyAdminJwt>
    try {
      payload = verifyAdminJwt(token)
    } catch {
      return ctx.response.unauthorized({ message: 'Invalid token' })
    }

    const userId = Number(payload.sub)
    if (!Number.isFinite(userId)) {
      return ctx.response.unauthorized({ message: 'Invalid token' })
    }

    if (!ctx.tenantDb) {
      return ctx.response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const user = await User.query({ connection: ctx.tenantDb.connectionName }).where('id', userId).first()
    if (!user || !user.isActive) {
      return ctx.response.unauthorized({ message: 'Invalid token' })
    }

    if (payload.tenantId !== ctx.tenant.id) {
      return ctx.response.forbidden({ message: 'Forbidden' })
    }
    if (payload.tenantSlug && payload.tenantSlug !== ctx.tenant.slug) {
      return ctx.response.forbidden({ message: 'Forbidden' })
    }
    if (user.tenantId !== ctx.tenantDb.tenantId) {
      return ctx.response.forbidden({ message: 'Forbidden' })
    }

    ctx.adminUser = user
    await next()
  }
}
