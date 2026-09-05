import type { HttpContext } from '@adonisjs/core/http'
import User from '#models/user'
import { DateTime } from 'luxon'

export default class AdminUsersController {
  async index({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const search = request.input('search', '')
    const role = request.input('role', '')
    const isActive = request.input('is_active', '')

    let query = User.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)

    if (search) {
      query = query.where((q) => {
        q.whereILike('full_name', `%${search}%`)
          .orWhereILike('email', `%${search}%`)
      })
    }

    if (role) {
      query = query.where('role', role)
    }

    if (isActive !== '') {
      query = query.where('is_active', isActive === 'true')
    }

    const users = await query
      .orderBy('created_at', 'desc')
      .paginate(page, limit)

    return response.ok(users)
  }

  async store({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const data = request.only(['fullName', 'email', 'password', 'role'])

    const existing = await User.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)
      .where('email', data.email)
      .first()

    if (existing) {
      return response.conflict({ message: 'A user with this email already exists' })
    }

    const user = await User.create(
      {
        ...data,
        tenantId: tenantDb.tenantId,
        isActive: true,
        invitedAt: DateTime.utc(),
      },
      { connection: tenantDb.connectionName }
    )

    return response.created(user)
  }

  async show({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const user = await User.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    return response.ok(user)
  }

  async update({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const user = await User.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const data = request.only(['fullName', 'role', 'isActive'])
    user.merge(data)
    await user.save()

    return response.ok(user)
  }

  async destroy({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const user = await User.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    user.isActive = false
    await user.save()

    return response.ok({ message: 'User deactivated' })
  }
}
