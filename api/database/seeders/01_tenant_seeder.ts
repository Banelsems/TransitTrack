import { BaseSeeder } from '@adonisjs/lucid/seeders'
import Tenant from '#models/tenant'

export default class extends BaseSeeder {
  async run() {
    await Tenant.updateOrCreateMany('slug', [
      {
        name: 'TransitTrack Demo',
        slug: 'demo',
        dbName: 'transittrack_tenant_demo',
        brandColor: '#2563eb',
        description: 'Démo officielle de la plateforme TransitTrack.',
        addressChina: 'Guangzhou, Baiyun District, Warehouse 12',
        addressLocal: 'Dakar, Sénégal, Rue 123',
        phoneChina: '+86 123 4567 8901',
        phoneLocal: '+221 77 123 45 67',
        workingHours: 'Lun-Ven: 9h-18h',
        suspended: false,
        isDemo: true,
      },
      {
        name: 'Cargo Express',
        slug: 'cargo',
        dbName: 'transittrack_tenant_cargo',
        brandColor: '#dc2626',
        description: 'Transport rapide et sécurisé vers l\'Afrique.',
        addressChina: 'Yiwu, International Trade City, Gate 4',
        addressLocal: 'Abidjan, Côte d\'Ivoire, Zone 4',
        phoneChina: '+86 138 0000 0000',
        phoneLocal: '+225 07 07 07 07 07',
        workingHours: 'Lun-Sam: 8h-20h',
        suspended: false,
        isDemo: true,
      },
      {
        name: 'Air Logistics',
        slug: 'air',
        dbName: 'transittrack_tenant_air',
        brandColor: '#16a34a',
        description: 'Spécialiste du fret aérien express.',
        addressChina: 'Shenzhen, Baoan Airport Logistics Center',
        addressLocal: 'Bamako, Mali, ACI 2000',
        phoneChina: '+86 139 9999 9999',
        phoneLocal: '+223 66 66 66 66',
        workingHours: '7j/7: 24h/24',
        suspended: false,
        isDemo: true,
      },
      {
        name: 'Suspended Logistics',
        slug: 'suspended',
        dbName: 'transittrack_tenant_suspended',
        brandColor: '#6b7280',
        description: 'Compte suspendu pour tests.',
        addressChina: 'Nowhere',
        addressLocal: 'Nowhere',
        suspended: true,
        isDemo: false,
      }
    ])
  }
}
