import { BaseSeeder } from '@adonisjs/lucid/seeders'
import Package from '#models/package'
import PackageSubscription from '#models/package_subscription'
import { faker } from '@faker-js/faker'

export default class extends BaseSeeder {
  async run() {
    const packages = await Package.all()

    for (const pkg of packages) {
      // 30% chance to have a subscriber
      if (Math.random() > 0.7) {
        const email = faker.internet.email()
        // Use firstOrNew or updateOrCreate with correct keys
        // Unique constraint might be on (packageId, channel, destination)
        
        await PackageSubscription.updateOrCreate({
          packageId: pkg.id,
          channel: 'EMAIL',
          destination: email,
        }, {
          tenantId: pkg.tenantId,
          packageId: pkg.id,
          channel: 'EMAIL',
          destination: email,
          unsubscribeToken: faker.string.uuid(),
          active: true,
          lastNotifiedEventId: null
        })
      }
    }
  }
}
