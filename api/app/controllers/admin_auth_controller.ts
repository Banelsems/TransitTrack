import type { HttpContext } from '@adonisjs/core/http'
import hash from '@adonisjs/core/services/hash'
import User from '#models/user'
import { signAdminJwt } from '#services/jwt_service'
import { adminLoginValidator } from '#validators/admin_login_validator'

export default class AdminAuthController {
  async login({ request, response, tenant, tenantDb }: HttpContext) {
    const payload = await request.validateUsing(adminLoginValidator)

    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const user = await User.query({ connection: tenantDb.connectionName })
      .select(['id', 'tenant_id', 'email', 'role', 'is_active', 'password'])
      .where('tenant_id', tenantDb.tenantId)
      .where('email', payload.email)
      .where('is_active', true)
      .first()

    if (!user || user.role !== 'ADMIN') {
      return response.unauthorized({ message: 'Invalid credentials' })
    }

    const ok = await hash.verify(user.password, payload.password)
    if (!ok) {
      return response.unauthorized({ message: 'Invalid credentials' })
    }

    const token = signAdminJwt({ sub: String(user.id), tenantId: tenant.id, tenantSlug: tenant.slug })
    return {
      token,
      token_type: 'Bearer',
    }
  }
}
