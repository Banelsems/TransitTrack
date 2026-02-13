import { BaseSeeder } from '@adonisjs/lucid/seeders'
import { faker } from '@faker-js/faker'
import { DateTime } from 'luxon'
import Tenant from '#models/tenant'
import User from '#models/user'
import ShippingRate from '#models/shipping_rate'
import Shipment from '#models/shipment'
import Package from '#models/package'
import TrackingEvent from '#models/tracking_event'

export default class extends BaseSeeder {
  async run() {
    const slug = process.env.TENANT_SLUG
    if (!slug) {
      return
    }

    const connectionName = this.client.connectionName
    const options = { connection: connectionName }

    const tenant = await Tenant.updateOrCreate(
      { slug },
      {
        name: `Tenant ${slug.toUpperCase()}`,
        slug,
        brandColor: faker.color.rgb({ format: 'hex' }),
        description: 'Base de données dédiée au transitaire (seed demo).',
        whatsappNumber: faker.phone.number({ style: 'international' }),
        addressChina: faker.location.streetAddress(),
        addressLocal: faker.location.streetAddress(),
        phoneChina: faker.phone.number({ style: 'international' }),
        phoneLocal: faker.phone.number({ style: 'international' }),
        workingHours: 'Lun-Sam: 9h-18h',
        suspended: false,
      },
      options
    )

    const adminUser = await User.updateOrCreate(
      { email: `admin@${slug}.com` },
      {
        fullName: `Admin ${slug}`,
        email: `admin@${slug}.com`,
        password: 'password',
        role: 'ADMIN',
        tenantId: tenant.id,
        isActive: true,
      },
      options
    )
    adminUser.useConnection(connectionName)
    adminUser.password = 'password'
    await adminUser.save()

    const staffUser = await User.updateOrCreate(
      { email: `staff@${slug}.com` },
      {
        fullName: `Staff ${slug}`,
        email: `staff@${slug}.com`,
        password: 'password',
        role: 'STAFF',
        tenantId: tenant.id,
        isActive: true,
      },
      options
    )
    staffUser.useConnection(connectionName)
    staffUser.password = 'password'
    await staffUser.save()

    const destinations = ['Sénégal', 'Côte d’Ivoire', 'Mali']
    for (const destination of destinations) {
      await ShippingRate.updateOrCreate(
        { tenantId: tenant.id, countryDestination: destination, transportType: 'AIR' },
        {
          pricePerKg: faker.number.int({ min: 6000, max: 12000 }).toString(),
          minimumCharge: '2000',
          estimatedDays: faker.number.int({ min: 3, max: 10 }),
          active: true,
        },
        options
      )
      await ShippingRate.updateOrCreate(
        { tenantId: tenant.id, countryDestination: destination, transportType: 'SEA' },
        {
          pricePerKg: faker.number.int({ min: 800, max: 2500 }).toString(),
          minimumCharge: faker.number.int({ min: 40000, max: 80000 }).toString(),
          estimatedDays: faker.number.int({ min: 25, max: 75 }),
          active: destination !== 'Mali',
        },
        options
      )
    }

    const shipmentStatuses = ['CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED'] as const
    for (const status of shipmentStatuses) {
      const shipment = await Shipment.updateOrCreate(
        { tenantId: tenant.id, reference: `SH-${slug.toUpperCase()}-${status}` },
        {
          tenantId: tenant.id,
          reference: `SH-${slug.toUpperCase()}-${status}`,
          status,
          notes: faker.lorem.sentence(),
        },
        options
      )

      for (let i = 0; i < 8; i++) {
        const trackingNumber = `TRK-${slug.toUpperCase()}-${status}-${i}`.slice(0, 32)
        const paymentStatus = faker.helpers.arrayElement(['UNPAID', 'PARTIAL', 'PAID', 'REFUNDED']) as any
        const amountDue = faker.number.int({ min: 1000, max: 50000 }).toString()
        const amountPaid =
          paymentStatus === 'PAID' ? amountDue : paymentStatus === 'PARTIAL' ? Math.floor(parseInt(amountDue) / 2).toString() : '0'

        const pkg = await Package.updateOrCreate(
          { trackingNumber },
          {
            tenantId: tenant.id,
            shipmentId: shipment.id,
            trackingNumber,
            status,
            weightKg: faker.number.float({ min: 0.3, max: 80, multipleOf: 0.1 }).toString(),
            description: faker.commerce.productName(),
            paymentStatus,
            amountDue: paymentStatus === 'UNPAID' ? null : amountDue,
            amountPaid,
            paidAt: paymentStatus === 'UNPAID' ? null : DateTime.now().minus({ days: faker.number.int({ min: 0, max: 30 }) }),
            paymentMethod: paymentStatus === 'UNPAID' ? null : faker.helpers.arrayElement(['CASH', 'WAVE', 'ORANGE_MONEY', 'STRIPE']),
            receiptRef: paymentStatus === 'UNPAID' ? null : faker.string.alphanumeric(10).toUpperCase(),
          },
          options
        )

        const existingEvent = await TrackingEvent.query(options).where('package_id', pkg.id).first()
        if (existingEvent) {
          continue
        }

        const events: Array<{ status: typeof status; title: string; location: string; daysAgo: number }> = [
          { status: 'CREATED', title: 'Colis créé', location: 'Entrepôt Chine', daysAgo: 10 },
        ]

        if (['IN_TRANSIT', 'ARRIVED', 'DELIVERED'].includes(status)) {
          events.push({ status: 'IN_TRANSIT', title: 'Expédié', location: 'Port/Aéroport Chine', daysAgo: 7 })
          events.push({ status: 'IN_TRANSIT', title: 'En transit', location: 'Transit', daysAgo: 4 })
        }

        if (['ARRIVED', 'DELIVERED'].includes(status)) {
          events.push({ status: 'ARRIVED', title: 'Arrivé', location: 'Port/Aéroport destination', daysAgo: 2 })
        }

        if (status === 'DELIVERED') {
          events.push({ status: 'DELIVERED', title: 'Livré', location: 'Agence', daysAgo: 0 })
        }

        if (status === 'CANCELLED') {
          events.push({ status: 'CANCELLED', title: 'Annulé', location: 'Entrepôt Chine', daysAgo: 0 })
        }

        for (const evt of events) {
          await TrackingEvent.create(
            {
              tenantId: tenant.id,
              packageId: pkg.id,
              status: evt.status,
              title: evt.title,
              description: null,
              location: evt.location,
              occurredAt: DateTime.now().minus({ days: evt.daysAgo }),
            },
            options
          )
        }
      }
    }
  }
}
