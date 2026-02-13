import { BaseSeeder } from '@adonisjs/lucid/seeders'
import User from '#models/user'

export default class extends BaseSeeder {
  async run() {
    // Demo Super Admin — can manage all demo tenants
    await User.updateOrCreate({ email: 'demo-superadmin@transittrack.com' }, {
      fullName: 'Demo Super Admin',
      email: 'demo-superadmin@transittrack.com',
      password: 'demo2024',
      role: 'ADMIN',
      tenantId: null,
      isActive: true,
    })

    // Additional demo users for the demo tenant
    const Tenant = (await import('#models/tenant')).default
    const demoTenant = await Tenant.findBy('slug', 'demo')

    if (demoTenant) {
      // Demo client user
      await User.updateOrCreate({ email: 'client@demo.com' }, {
        fullName: 'Marie Dupont',
        email: 'client@demo.com',
        password: 'demo2024',
        role: 'STAFF',
        tenantId: demoTenant.id,
        isActive: true,
      })

      // Demo manager user
      await User.updateOrCreate({ email: 'manager@demo.com' }, {
        fullName: 'Jean-Pierre Konaté',
        email: 'manager@demo.com',
        password: 'demo2024',
        role: 'ADMIN',
        tenantId: demoTenant.id,
        isActive: true,
      })
    }

    // Additional demo users for cargo tenant
    const cargoTenant = await Tenant.findBy('slug', 'cargo')
    if (cargoTenant) {
      await User.updateOrCreate({ email: 'ops@cargo.com' }, {
        fullName: 'Amadou Diallo',
        email: 'ops@cargo.com',
        password: 'demo2024',
        role: 'STAFF',
        tenantId: cargoTenant.id,
        isActive: true,
      })
    }

    // Additional demo users for air tenant
    const airTenant = await Tenant.findBy('slug', 'air')
    if (airTenant) {
      await User.updateOrCreate({ email: 'ops@air.com' }, {
        fullName: 'Fatou Sow',
        email: 'ops@air.com',
        password: 'demo2024',
        role: 'STAFF',
        tenantId: airTenant.id,
        isActive: true,
      })
    }
  }
}
