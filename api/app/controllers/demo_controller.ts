import type { HttpContext } from '@adonisjs/core/http'
import * as demoService from '#services/demo_service'
import User from '#models/user'
import hash from '@adonisjs/core/services/hash'
import Package from '#models/package'
import TrackingEvent from '#models/tracking_event'

export default class DemoController {
  async trackingNumbers({ response }: HttpContext) {
    return response.ok(demoService.getDemoTrackingNumbers())
  }

  async accounts({ response }: HttpContext) {
    return response.ok(demoService.getDemoAccounts())
  }

  async track({ params, response }: HttpContext) {
    const demoTenant = await demoService.getDemoTenant()
    if (!demoTenant) {
      return response.notFound({ message: 'Demo tenant not configured' })
    }

    const pkg = await Package.query()
      .where('tenant_id', demoTenant.id)
      .where('tracking_number', params.number)
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Demo tracking number not found' })
    }

    const events = await TrackingEvent.query()
      .where('package_id', pkg.id)
      .orderBy('occurred_at', 'asc')

    return response.ok({
      package: {
        id: pkg.id,
        tracking_number: pkg.trackingNumber,
        status: pkg.status,
        description: pkg.description,
      },
      events: events.map((e) => ({
        id: e.id,
        status: e.status,
        title: e.title,
        description: e.description,
        location: e.location,
        occurred_at: e.occurredAt,
      })),
    })
  }

  async login({ request, response }: HttpContext) {
    const { email, password } = request.only(['email', 'password'])

    const user = await User.query().where('email', email).first()
    if (!user) {
      return response.unauthorized({ message: 'Invalid credentials' })
    }

    const valid = await hash.verify(user.password, password)
    if (!valid) {
      return response.unauthorized({ message: 'Invalid credentials' })
    }

    return response.ok({
      message: 'Demo login successful',
      user: {
        id: user.id,
        email: user.email,
        full_name: user.fullName,
        tenant_id: user.tenantId,
        role: user.role,
      },
    })
  }

  async seed({ response }: HttpContext) {
    const result = await demoService.seedDemoData()
    return response.ok(result)
  }

  async reset({ response }: HttpContext) {
    const result = await demoService.resetDemoData()
    return response.ok(result)
  }
}
