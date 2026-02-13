import { BaseSeeder } from '@adonisjs/lucid/seeders'
import Shipment from '#models/shipment'
import Tenant from '#models/tenant'
import { faker } from '@faker-js/faker'

export default class extends BaseSeeder {
  async run() {
    const tenants = await Tenant.all()

    for (const tenant of tenants) {
      const statuses = ['CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED'] as const

      for (const status of statuses) {
        await Shipment.updateOrCreate({
          tenantId: tenant.id,
          reference: `SH-${tenant.slug.toUpperCase()}-${status}`,
        }, {
          status: status,
          notes: faker.lorem.sentence(),
        })
      }
    }
  }
}
