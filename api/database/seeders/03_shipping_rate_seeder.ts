import { BaseSeeder } from '@adonisjs/lucid/seeders'
import ShippingRate from '#models/shipping_rate'
import Tenant from '#models/tenant'

export default class extends BaseSeeder {
  async run() {
    const tenants = await Tenant.all()

    for (const tenant of tenants) {
      // 1. AIR Rates
      await ShippingRate.updateOrCreate({
        tenantId: tenant.id,
        countryDestination: 'Sénégal',
        transportType: 'AIR'
      }, {
        pricePerKg: '8000',
        minimumCharge: '2000',
        estimatedDays: 5,
        active: true
      })

      await ShippingRate.updateOrCreate({
        tenantId: tenant.id,
        countryDestination: 'Côte d\'Ivoire',
        transportType: 'AIR'
      }, {
        pricePerKg: '7500',
        minimumCharge: '2000',
        estimatedDays: 6,
        active: true
      })

      // 2. SEA Rates
      await ShippingRate.updateOrCreate({
        tenantId: tenant.id,
        countryDestination: 'Sénégal',
        transportType: 'SEA'
      }, {
        pricePerKg: '1500', // Usually per CBM but schema says per Kg or unit
        minimumCharge: '50000',
        estimatedDays: 45,
        active: true
      })

      // 3. Inactive Rate (Edge Case)
      await ShippingRate.updateOrCreate({
        tenantId: tenant.id,
        countryDestination: 'Mali',
        transportType: 'SEA'
      }, {
        pricePerKg: '2000',
        minimumCharge: '60000',
        estimatedDays: 60,
        active: false // Inactive
      })
    }
  }
}
