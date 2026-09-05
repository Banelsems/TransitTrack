import type { HttpContext } from '@adonisjs/core/http'
import Tenant from '#models/tenant'
import db from '@adonisjs/lucid/services/db'

export default class SuperAdminTenantsController {
  async index({ request, response }: HttpContext) {
    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const search = request.input('search', '')
    const status = request.input('status', '')

    let query = Tenant.query()

    if (search) {
      query = query.where((q) => {
        q.whereILike('name', `%${search}%`)
          .orWhereILike('slug', `%${search}%`)
      })
    }

    if (status === 'active') {
      query = query.where('suspended', false)
    } else if (status === 'suspended') {
      query = query.where('suspended', true)
    } else if (status === 'demo') {
      query = query.where('is_demo', true)
    }

    const tenants = await query
      .orderBy('created_at', 'desc')
      .paginate(page, limit)

    return response.ok(tenants)
  }

  async store({ request, response }: HttpContext) {
    const data = request.only([
      'name', 'slug', 'brandColor', 'logoUrl', 'contactEmail',
      'contactPhone', 'address', 'isDemo', 'planId',
    ])

    const existing = await Tenant.findBy('slug', data.slug)
    if (existing) {
      return response.conflict({ message: 'A tenant with this slug already exists' })
    }

    const tenant = await Tenant.create(data)
    return response.created(tenant)
  }

  async show({ response, params }: HttpContext) {
    const tenant = await Tenant.findOrFail(params.id)
    return response.ok(tenant)
  }

  async update({ request, response, params }: HttpContext) {
    const tenant = await Tenant.findOrFail(params.id)

    const data = request.only([
      'name', 'brandColor', 'logoUrl', 'contactEmail',
      'contactPhone', 'address', 'suspended', 'isDemo', 'planId',
    ])

    tenant.merge(data)
    await tenant.save()

    return response.ok(tenant)
  }

  async metrics({ response }: HttpContext) {
    const totalTenants = await Tenant.query().count('* as total')
    const activeTenants = await Tenant.query().where('suspended', false).count('* as total')
    const demoTenants = await Tenant.query().where('is_demo', true).count('* as total')
    const suspendedTenants = await Tenant.query().where('suspended', true).count('* as total')

    let planDistribution: any = []
    try {
      const result = await db.rawQuery(`
        SELECT p.name as plan_name, COUNT(t.id) as count
        FROM tenants t
        LEFT JOIN plans p ON t.plan_id = p.id
        GROUP BY p.name
        ORDER BY count DESC
      `)
      planDistribution = result?.rows || result || []
    } catch {
      // plan_id column may not exist on all setups
    }

    return response.ok({
      total_tenants: Number(totalTenants[0]?.$extras?.total || 0),
      active_tenants: Number(activeTenants[0]?.$extras?.total || 0),
      demo_tenants: Number(demoTenants[0]?.$extras?.total || 0),
      suspended_tenants: Number(suspendedTenants[0]?.$extras?.total || 0),
      plan_distribution: planDistribution,
    })
  }
}
