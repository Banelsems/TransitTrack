import { BaseSeeder } from '@adonisjs/lucid/seeders'
import TrackingEvent from '#models/tracking_event'
import Package from '#models/package'
import { DateTime } from 'luxon'

export default class extends BaseSeeder {
  async run() {
    const packages = await Package.all()

    for (const pkg of packages) {
      // Avoid duplicate events if run multiple times (simple check)
      const existingEvents = await TrackingEvent.query().where('packageId', pkg.id)
      if (existingEvents.length > 0) continue

      const events: { status: string, title: string, description: string, location: string, timeOffset: number }[] = []

      // 1. Created Event (Always)
      events.push({
        status: 'CREATED',
        title: 'Colis créé',
        description: 'Le colis a été enregistré dans le système.',
        location: 'Chine Warehouse',
        timeOffset: 10 // 10 days ago
      })

      // 2. In Transit
      if (['IN_TRANSIT', 'ARRIVED', 'DELIVERED'].includes(pkg.status)) {
        events.push({
          status: 'IN_TRANSIT',
          title: 'Expédié vers destination',
          description: 'Le colis a quitté l\'entrepôt de départ.',
          location: 'Guangzhou Port',
          timeOffset: 8
        })
        
        events.push({
          status: 'IN_TRANSIT',
          title: 'En transit',
          description: 'Le colis est en route.',
          location: 'En mer / Dans les airs',
          timeOffset: 5
        })
      }

      // 3. Arrived
      if (['ARRIVED', 'DELIVERED'].includes(pkg.status)) {
        events.push({
          status: 'ARRIVED',
          title: 'Arrivé au pays de destination',
          description: 'Le colis est arrivé et est en cours de dédouanement.',
          location: 'Dakar Port / Airport',
          timeOffset: 2
        })
      }

      // 4. Delivered
      if (pkg.status === 'DELIVERED') {
        events.push({
          status: 'DELIVERED',
          title: 'Livré',
          description: 'Le colis a été récupéré par le client.',
          location: 'Agence Dakar',
          timeOffset: 0
        })
      }
      
      // 5. Cancelled
      if (pkg.status === 'CANCELLED') {
         events.push({
          status: 'CANCELLED',
          title: 'Annulé',
          description: 'L\'envoi a été annulé.',
          location: 'Chine Warehouse',
          timeOffset: 0
        })
      }

      // Insert events
      for (const evt of events) {
        await TrackingEvent.create({
          tenantId: pkg.tenantId,
          packageId: pkg.id,
          status: evt.status as any,
          title: evt.title,
          description: evt.description,
          location: evt.location,
          occurredAt: DateTime.now().minus({ days: evt.timeOffset }),
        })
      }
    }
  }
}
