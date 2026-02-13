import { BaseSeeder } from '@adonisjs/lucid/seeders'
import Package from '#models/package'
import Tenant from '#models/tenant'
import Shipment from '#models/shipment'
import { faker } from '@faker-js/faker'
import { DateTime } from 'luxon'

export default class extends BaseSeeder {
  async run() {
    const tenants = await Tenant.all()

    for (const tenant of tenants) {
      const shipments = await Shipment.query().where('tenantId', tenant.id)

      // 1. Packages linked to Shipments
      for (const shipment of shipments) {
        // Create 5 packages per shipment
        for (let i = 0; i < 5; i++) {
          const trackingNumber = `TRK-${tenant.slug.toUpperCase()}-${shipment.status}-${i}`.substring(0, 20)
          
          // Align package status with shipment status generally, but allow variance
          let status: 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED' = shipment.status
          if (shipment.status === 'ARRIVED') {
            // Some might be delivered already
             status = Math.random() > 0.5 ? 'DELIVERED' : 'ARRIVED'
          }

          const paymentStatus = faker.helpers.arrayElement(['UNPAID', 'PARTIAL', 'PAID', 'REFUNDED']) as any
          const amountDue = faker.commerce.price({ min: 1000, max: 50000, dec: 0 })
          let amountPaid = '0'
          let paidAt = null
          
          if (paymentStatus === 'PAID') {
            amountPaid = amountDue
            paidAt = DateTime.now().minus({ days: faker.number.int({ min: 1, max: 30 }) })
          } else if (paymentStatus === 'PARTIAL') {
             amountPaid = (parseInt(amountDue) / 2).toString()
             paidAt = DateTime.now().minus({ days: faker.number.int({ min: 1, max: 5 }) })
          }

          await Package.updateOrCreate({ trackingNumber }, {
            tenantId: tenant.id,
            shipmentId: shipment.id,
            status: status,
            weightKg: faker.number.float({ min: 0.5, max: 50, multipleOf: 0.1 }).toString(),
            description: faker.commerce.productName(),
            paymentStatus: paymentStatus,
            amountDue: amountDue,
            amountPaid: amountPaid,
            paidAt: paidAt,
            paymentMethod: paymentStatus !== 'UNPAID' ? faker.helpers.arrayElement(['CASH', 'ORANGE_MONEY', 'WAVE', 'STRIPE']) : null,
            receiptRef: paymentStatus !== 'UNPAID' ? faker.string.alphanumeric(10).toUpperCase() : null,
          })
        }
      }

      // 2. Orphaned Packages (No Shipment) - "Warehouse Receive"
      for (let i = 0; i < 10; i++) {
        const trackingNumber = `TRK-${tenant.slug.toUpperCase()}-PENDING-${i}`
        await Package.updateOrCreate({ trackingNumber }, {
          tenantId: tenant.id,
          shipmentId: null,
          status: 'CREATED',
          weightKg: faker.number.float({ min: 0.5, max: 20, multipleOf: 0.1 }).toString(),
          description: `Pending: ${faker.commerce.productName()}`,
          paymentStatus: 'UNPAID',
          amountDue: null, // Not yet rated
          amountPaid: '0',
          paidAt: null,
        })
      }
      
      // 3. Edge Case: Cancelled but Paid (Refund needed)
      await Package.updateOrCreate({ trackingNumber: `TRK-${tenant.slug.toUpperCase()}-REFUND-ME` }, {
        tenantId: tenant.id,
        shipmentId: null,
        status: 'CANCELLED',
        weightKg: '5.0',
        description: 'Cancelled Item',
        paymentStatus: 'PAID', // Contradiction/Edge case
        amountDue: '5000',
        amountPaid: '5000',
        paidAt: DateTime.now(),
        paymentMethod: 'WAVE',
      })
    }
  }
}
