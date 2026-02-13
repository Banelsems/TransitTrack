import { BaseSeeder } from '@adonisjs/lucid/seeders'
import User from '#models/user'
import Tenant from '#models/tenant'

export default class extends BaseSeeder {
  async run() {
    const tenants = await Tenant.all()

    // 1. Super Admin (No Tenant) - If the system supports it
    // Using updateOrCreate to prevent duplicates
    await User.updateOrCreate({ email: 'superadmin@transittrack.com' }, {
      fullName: 'Super Administrator',
      email: 'superadmin@transittrack.com',
      password: 'password',
      role: 'ADMIN', // Assuming Super Admin is just an Admin with null tenant
      tenantId: null,
      isActive: true,
    })

    // 2. Users per Tenant
    for (const tenant of tenants) {
      // Tenant Admin
      await User.updateOrCreate({ email: `admin@${tenant.slug}.com` }, {
        fullName: `${tenant.name} Admin`,
        email: `admin@${tenant.slug}.com`,
        password: 'password',
        role: 'ADMIN',
        tenantId: tenant.id,
        isActive: true,
      })

      // Tenant Staff
      await User.updateOrCreate({ email: `staff@${tenant.slug}.com` }, {
        fullName: `${tenant.name} Staff`,
        email: `staff@${tenant.slug}.com`,
        password: 'password',
        role: 'STAFF',
        tenantId: tenant.id,
        isActive: true,
      })

      // Inactive User
      await User.updateOrCreate({ email: `inactive@${tenant.slug}.com` }, {
        fullName: `${tenant.name} Inactive`,
        email: `inactive@${tenant.slug}.com`,
        password: 'password',
        role: 'STAFF',
        tenantId: tenant.id,
        isActive: false,
      })
    }
  }
}
